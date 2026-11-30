//! パッケージ（MSIX）として動いているかの判定。
//!
//! Store から入れたもの（と、手元でフォルダのまま登録したもの）はパッケージの ID を持つ。
//! そのときは HKCU への書き込みがアプリ専用の場所に振り替えられ、エクスプローラーからは見えないので、
//! レジストリを使うエクスプローラー連携は効かない。

use windows::Win32::Foundation::{ERROR_INSUFFICIENT_BUFFER, ERROR_SUCCESS};
use windows::Win32::Storage::Packaging::Appx::GetCurrentPackageFullName;

/// パッケージの ID を持って動いているか。
///
/// ID が無ければ `APPMODEL_ERROR_NO_PACKAGE` が返る。名前を入れる場所を渡さずに長さだけを問い合わせるので、
/// ID があれば `ERROR_INSUFFICIENT_BUFFER` が返る。ほかのエラーのときは、パッケージでないものとして扱う。
pub fn is_packaged() -> bool {
    let mut len = 0u32;
    // SAFETY: 長さを受け取る変数だけを渡し、名前を入れる場所は渡さない。
    let result = unsafe { GetCurrentPackageFullName(&mut len, None) };
    result == ERROR_INSUFFICIENT_BUFFER || result == ERROR_SUCCESS
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_process_is_not_packaged() {
        // テストの exe はパッケージの外で動く。
        assert!(!is_packaged());
    }
}
