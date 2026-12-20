package ref

// v0.1

refPtr :: struct($T: typeid) {
	ptr: ^T,
	ref: i16,
}

makeRef :: proc {
	makeRefexist,
	makeRefNil,
}

makeRefexist :: proc(r: ^refPtr($T)) -> ^refPtr(T) {
	if r.ptr == nil {
		r.ptr = new(T)
	}
	
	if r.ref == -1 {
		return nil
	}

	r.ref += 1
	return r
}

makeRefNil :: proc($T: typeid) -> ^refPtr(T) {
	a: ^refPtr(T) = new(refPtr(T))
	return makeRefexist(a)
}

demakeRef :: proc(r: ^refPtr($T)) {
	r.ref -= 1
	if r.ref == 0 {
		free(r.ptr)
		r.ptr = nil
		free(r)
		r.ref = -1
	}
}
