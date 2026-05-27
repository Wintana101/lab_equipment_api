🧪 LAB EQUIPMENT API TESTS

This document contains full curl commands for testing all endpoints and edge cases of the Lab Equipment API.

1. CATEGORY TESTS
GET all categories
curl http://localhost:3000/categories
CREATE category
curl -X POST http://localhost:3000/categories \
-H "Content-Type: application/json" \
-d '{"category": {"name": "Biology"}}'
UPDATE category
curl -X PATCH http://localhost:3000/categories/1 \
-H "Content-Type: application/json" \
-d '{"category": {"name": "Updated Biology"}}'
DELETE category
curl -X DELETE http://localhost:3000/categories/1
2. EQUIPMENT TESTS
GET equipment
curl http://localhost:3000/equipment
CREATE equipment
curl -X POST http://localhost:3000/equipment \
-H "Content-Type: application/json" \
-d '{
  "equipment": {
    "name": "Microscope",
    "serial_number": "MIC-202",
    "status": "available",
    "category_id": 1
  }
}'
UPDATE equipment
curl -X PATCH http://localhost:3000/equipment/1 \
-H "Content-Type: application/json" \
-d '{"equipment": {"status": "maintenance"}}'
DELETE equipment
curl -X DELETE http://localhost:3000/equipment/1
3. MAINTENANCE RECORD TESTS
GET maintenance records
curl http://localhost:3000/maintenance_records
CREATE maintenance record
curl -X POST http://localhost:3000/maintenance_records \
-H "Content-Type: application/json" \
-d '{
  "maintenance_record": {
    "description": "Lens cleaned",
    "performed_at": "2026-05-24T10:00:00Z",
    "equipment_id": 1
  }
}'
4. EDGE CASE TESTS
1. Invalid serial number
curl -X POST http://localhost:3000/equipment \
-d '{"equipment":{"serial_number":"abc"}}'
2. Invalid status value
curl -X POST http://localhost:3000/equipment \
-d '{"equipment":{"status":"broken"}}'
3. Missing category
curl -X POST http://localhost:3000/equipment \
-d '{"equipment":{"category_id":999}}'
4. Duplicate category name
curl -X POST http://localhost:3000/categories \
-d '{"category":{"name":"Electronics"}}'
5. Future maintenance date
curl -X POST http://localhost:3000/maintenance_records \
-d '{"maintenance_record":{"performed_at":"2099-01-01","equipment_id":1}}'
6. Delete category with equipment
curl -X DELETE http://localhost:3000/categories/1
7. Get non-existent category
curl http://localhost:3000/categories/999
8. Get non-existent equipment
curl http://localhost:3000/equipment/999
9. Update non-existent category
curl -X PATCH http://localhost:3000/categories/999 \
-H "Content-Type: application/json" \
-d '{"category": {"name": "Test"}}'
10. Invalid maintenance equipment_id
curl -X POST http://localhost:3000/maintenance_records \
-d '{"maintenance_record":{"equipment_id":999}}'