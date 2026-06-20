curl -X POST http://127.0.0.1:8000/Cravely/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@test.com", "password":"test"}' \
  -c cookies.txt



curl -b cookies.txt http://127.0.0.1:8000/Cravely/clearAllData
curl -b cookies.txt http://127.0.0.1:8000/Cravely/importData
curl -b cookies.txt http://127.0.0.1:8000/Cravely/admin/fill_calories

rm cookies.txt