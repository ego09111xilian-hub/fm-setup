import Foundation
import DeviceCheck

let sem = DispatchSemaphore(value: 0)
let d = DCDevice.current
if !d.isSupported {
    print("DCHECK unsupported")
    exit(2)
}
d.generateToken { data, err in
    if let e = err { print("DCHECK error: \(e)"); sem.signal(); return }
    guard let data = data else { print("DCHECK nil"); sem.signal(); return }
    print("DCHECK_B64=\(data.base64EncodedString())")
    print("DCHECK_LEN=\(data.count)")
    sem.signal()
}
_ = sem.wait(timeout: .now() + 30)
