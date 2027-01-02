<?php
final class Validator
{
    public static function text(array $input, string $key): string
    {
        return isset($input[$key]) && is_string($input[$key]) ? $input[$key] : '';
    }

    public static function requiredText(array $input, string $key, int $maxLength = 255): string
    {
        $value = trim(self::text($input, $key));
        if ($value === '' || strlen($value) > $maxLength) throw new ApiException("{$key} wajib diisi dan terlalu panjang.", 422);
        return $value;
    }
}
