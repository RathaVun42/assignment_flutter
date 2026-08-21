<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Phone extends Model
{
    protected $fillable = [
        'brand_id',
        'category_id',
        'name',
        'model',
        'price',
        'stock',
        'ram',
        'storage',
        'color',
        'battery_capacity',
        'image',
        'description',
    ];

    public function brand()
    {
        return $this->belongsTo(Brand::class);
    }

    public function category()
    {
        return $this->belongsTo(Category::class);
    }
    public function stockMovements()
{
    return $this->hasMany(StockMovement::class)->latest();
}
}