<?php
namespace App\Services;

use App\Models\Payment;
use Illuminate\Support\Facades\Http;
use KHQR\BakongKHQR;
use KHQR\Helpers\KHQRData;
use KHQR\Models\IndividualInfo;

class BakongService
{
    private string $base_url;
    private string $token;

    public function __construct()
    {
        $this->base_url = config('bakong.bakong_url');
        $this->token = config('bakong.bakong_token');
    }
    public function testConn()
    {
        return Http::get($this->base_url);
    }
    private function client()
    {
        return Http::withToken($this->token);
    }
    public function generateQr(Payment $payment)
    {
        // $expirationTimestamp = now()
        //     ->addMinutes(15)
        //     ->timestamp * 1000;

        $individualInfo = new IndividualInfo(
            bakongAccountID: config('bakong.bakong_account_id'),
            merchantName: config('bakong.bakong_merchant_name'),
            merchantCity: config('bakong.bakong_merchant_city'),
            currency: $payment->currency === 'KHR'
            ? KHQRData::CURRENCY_KHR
            : KHQRData::CURRENCY_USD,
            amount: (float) $payment->amount,
            expirationTimestamp: $payment->expires_at->getTimestampMs(),
        );

        $result = BakongKHQR::generateIndividual($individualInfo);

        return $result->data;
    }

    public function generateDeeplink(string $qr)
    {
        return $this->client()->post(
        $this->base_url . '/v1/generate_deeplink_by_qr',
        [
            'qr' => $qr,
        ]
    );
    }

    public function checkTransaction(string $md5)
    {
        return $this->client()
            ->post(
                $this->base_url . '/v1/check_transaction_by_md5',
                [
                    'md5' => $md5,
                ]
            );
    }
}