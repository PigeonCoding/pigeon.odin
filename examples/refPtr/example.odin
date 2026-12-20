package refPtr

import ref "../../refPtr"
import "core:fmt"

main :: proc() {
	a: ^ref.refPtr(int) = ref.makeRef(int)
	defer ref.demakeRef(a)

	ref.makeRef(a)
	fmt.println(a)
	ref.demakeRef(a)
	fmt.println(a)

}
