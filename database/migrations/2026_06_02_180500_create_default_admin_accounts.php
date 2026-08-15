<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        if (!Schema::hasTable('users') || !Schema::hasTable('roles') || !Schema::hasTable('model_has_roles')) {
            return;
        }

        $accounts = [
            [
                'name' => 'System Admin',
                'email' => 'admin@school.test',
                'password' => 'Admin@123',
                'role' => 'admin',
            ],
            [
                'name' => 'Super Admin',
                'email' => 'superadmin@school.test',
                'password' => 'SuperAdmin@123',
                'role' => 'super_admin',
            ],
        ];

        foreach ($accounts as $account) {
            DB::table('roles')->updateOrInsert(
                ['name' => $account['role'], 'guard_name' => 'web'],
                ['created_at' => now(), 'updated_at' => now()]
            );

            $user = DB::table('users')->where('email', $account['email'])->first();

            if (!$user) {
                $userId = DB::table('users')->insertGetId([
                    'name' => $account['name'],
                    'email' => $account['email'],
                    'password' => Hash::make($account['password']),
                    'status' => 'active',
                    'created_at' => now(),
                    'updated_at' => now(),
                ]);
            } else {
                $userId = $user->id;

                DB::table('users')
                    ->where('id', $userId)
                    ->update([
                        'status' => 'active',
                        'blocked_at' => null,
                        'suspended_until' => null,
                        'updated_at' => now(),
                    ]);
            }

            $roleId = DB::table('roles')
                ->where('name', $account['role'])
                ->where('guard_name', 'web')
                ->value('id');

            DB::table('model_has_roles')->updateOrInsert([
                'role_id' => $roleId,
                'model_type' => 'App\\Models\\User',
                'model_id' => $userId,
            ]);
        }
    }

    public function down(): void
    {
        if (!Schema::hasTable('users')) {
            return;
        }

        DB::table('users')
            ->whereIn('email', ['admin@school.test', 'superadmin@school.test'])
            ->delete();
    }
};
