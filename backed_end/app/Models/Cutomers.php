<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Cutomers extends Model
{
    use HasFactory;
    final $fillable = [
        'name',
        'email',
        'password',
        'avatar',
        'tel'
    ];
}
