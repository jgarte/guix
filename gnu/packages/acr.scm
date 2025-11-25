;;; GNU Guix --- Functional package management for GNU
;;; Copyright © 2025 Anderson Torres <anderson.torres.8519@gmail.com>
;;;
;;; This file is part of GNU Guix.
;;;
;;; GNU Guix is free software; you can redistribute it and/or modify it
;;; under the terms of the GNU General Public License as published by
;;; the Free Software Foundation; either version 3 of the License, or (at
;;; your option) any later version.
;;;
;;; GNU Guix is distributed in the hope that it will be useful, but
;;; WITHOUT ANY WARRANTY; without even the implied warranty of
;;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;;; GNU General Public License for more details.
;;;
;;; You should have received a copy of the GNU General Public License
;;; along with GNU Guix.  If not, see <http://www.gnu.org/licenses/>.

(define-module (gnu packages acr)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (guix packages)
  #:use-module (guix gexp)
  #:use-module (guix git-download)
  #:use-module (guix build-system gnu))

(define-public acr
  (package
    (name "acr")
    (version "2.2.4")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
              (url "https://github.com/radareorg/acr")
              (commit version)))
       (file-name (git-file-name name version))
       (sha256
        (base32
         "1qd7p50b9gkh2ihf7gs6xpdkb5jk8frg90ajqlw1pbza8735f9q1"))
       (snippet
        #~(begin
            (use-modules (guix build utils))
            (delete-file "configure")))))
    (build-system gnu-build-system)
    (arguments
     (list
      #:tests? #f                     ; No tests
      #:phases
      #~(modify-phases %standard-phases
          (delete 'bootstrap)
          (add-after 'patch-source-shebangs 'bootstrap-after-patch-source-shebangs
            (assoc-ref %standard-phases 'bootstrap)))))
    (synopsis "Autoconf replacement")
    (description
     "@acronym{ACR, Autoconf Replacement} tries to replace autoconf
functionality generating a full-compatible configure script, but relying on
Bourne shell script instead of m4.")
    (home-page "https://github.com/radareorg/acr")
    (license license:gpl2)))

