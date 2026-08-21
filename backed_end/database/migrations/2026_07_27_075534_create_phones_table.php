<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
      Schema::create('phones', function (Blueprint $table) {

    $table->id();

    $table->foreignId('brand_id')->constrained()->onDelete('cascade');
    $table->foreignId('category_id')->constrained()->onDelete('cascade');
    $table->string('name');
    $table->string('model')->nullable();
    $table->decimal('price',10,2);
    $table->integer('stock')->default(0);
    $table->string('ram');
    $table->string('storage');
    $table->string('color')->nullable();
    $table->string('battery_capacity')->nullable();

    // Add this line
    $table->string('image')->nullable();

    $table->text('description')->nullable();

    $table->timestamps();
});
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('phones');
    }
};
