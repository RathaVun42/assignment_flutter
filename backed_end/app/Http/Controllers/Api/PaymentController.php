<?php

namespace App\Http\Controllers\Api;

use App\Classes\PaymentStatus;
use App\Classes\Status;
use App\Http\Controllers\Controller;
use App\Http\Requests\Payment as RequestsPayment;
use App\Models\Order;
use App\Models\Payment;
use App\Services\BakongService;
use Illuminate\Http\Request;

class PaymentController extends Controller
{
    public function testConn(BakongService $bakongService)
    {
        return $bakongService->testConn();
        ;
    }
    public function store(RequestsPayment $request, BakongService $bakong)
    {
        $order = Order::findOrFail($request->order_id);
        $payment = Payment::create([
            'order_id' => $request->order_id,
            'amount' => $order->total,
            'currency' => $order->currency,
            'status' => PaymentStatus::Pending,
            'expires_at' => now()->addMinutes(2),
        ]);

        $qrData = $bakong->generateQr($payment);

        $deeplinkResponse = $bakong->generateDeeplink($qrData['qr']);

        $deeplinkData = $deeplinkResponse->json('data');

        $payment->update([
            'qr' => $qrData['qr'],
            'md5' => $qrData['md5'],
            'deeplink' => $deeplinkData['shortLink'] ?? null,
        ]);

        return response()->json($payment);
    }

    public function check(Request $request, BakongService $bakong)
    {
        $request->validate([
            'md5' => ['required', 'string'],
        ]);
        $payment = Payment::where('md5', $request->md5)->firstOrFail();
        if ($payment->status === PaymentStatus::Paid) {
            return response()->json($payment);
        }
        $order = Order::findOrFail($payment->order->id);
        $response = $bakong->checkTransaction($payment->md5);
        if ($response->successful() && $response->json('responseCode') === 0) {

            $data = $response->json('data');

            $amountMatches = (float) $data['amount'] === (float) $payment->amount;

            $currencyMatches = $data['currency'] === $payment->currency;

            if ($amountMatches && $currencyMatches) {
                $payment->update([
                    'status' => PaymentStatus::Paid,
                    'bakong_hash' => $data['hash'],
                    'transaction_id' => $data['externalRef'],
                    'paid_at' => now(),
                ]);

                $order->update([
                    'status' => PaymentStatus::Paid,
                ]);
            }

            return response()->json($payment->fresh());
        }
    }
    public function deeplink(Request $request, BakongService $bakong)
    {
        $request->validate([
            'qr' => ['required', 'string'],
        ]);

        $response = $bakong->generateDeeplink($request->qr);

        return response()->json(
            $response->json(),
            $response->status()
        );
    }
}