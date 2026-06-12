# Maintainer: kusanaginoturugi <kusanaginoturugi(at)gmail.com>

pkgname=manglow
pkgver=0.2.0
pkgrel=1
pkgdesc="Render man pages as Markdown with glow"
arch=('any')
url="https://github.com/kusanaginoturugi/manglow"
license=('MIT')
depends=('fzf' 'glow' 'man-db' 'pandoc-cli')
source=('manglow' 'LICENSE' 'README.md')
sha256sums=('9ea8a259ac1ee62a75780e600ee3e09d82868ca8b31b4f0175f6e286739cd4fc'
            'e7914ad157f1647dbba83aa97e1aabdd4bf0de817af4c75f747be785319bac25'
            'c9edd9242bb853a3dd19c6734acff16aa14424ae13bfdbff8b8aff80684a7f2f')

package() {
  install -Dm755 manglow "${pkgdir}/usr/bin/manglow"
  install -Dm644 LICENSE "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
  install -Dm644 README.md "${pkgdir}/usr/share/doc/${pkgname}/README.md"
}
