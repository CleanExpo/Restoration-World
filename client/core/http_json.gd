class_name RWHttp
extends RefCounted
## Minimal JSON-over-HTTP helper. Returns {"status": int, "body": Variant, "ok": bool}.
## status 0 means the request could not be made or completed.


static func request(owner: Node, method: HTTPClient.Method, url: String, body: Variant = null,
		extra_headers: PackedStringArray = PackedStringArray()) -> Dictionary:
	var http := HTTPRequest.new()
	http.timeout = 10.0
	owner.add_child(http)
	var headers := PackedStringArray(["content-type: application/json", "accept: application/json"])
	headers.append_array(extra_headers)
	var data := "" if body == null else JSON.stringify(body)
	var err := http.request(url, headers, method, data)
	if err != OK:
		http.queue_free()
		return {"status": 0, "body": null, "ok": false, "error": err}
	var res: Array = await http.request_completed
	http.queue_free()
	if int(res[0]) != HTTPRequest.RESULT_SUCCESS:
		return {"status": 0, "body": null, "ok": false, "error": int(res[0])}
	var text := (res[3] as PackedByteArray).get_string_from_utf8()
	var parsed: Variant = JSON.parse_string(text) if text != "" else null
	return {"status": int(res[1]), "body": parsed, "ok": int(res[1]) >= 200 and int(res[1]) < 300}


static func get_json(owner: Node, url: String) -> Dictionary:
	return await request(owner, HTTPClient.METHOD_GET, url)


static func post_json(owner: Node, url: String, body: Variant) -> Dictionary:
	return await request(owner, HTTPClient.METHOD_POST, url, body)
