(define (problem assembly)
  (:domain assembly)

  (:objects
    gray orange purple yellow
  )

  (:init
    (arm-empty)

    (not (is-upright gray))
    (is-upright orange)
    (is-upright purple)
    (is-upright yellow)
    (not (inserted gray))
    (not (inserted orange))
    (inserted purple)
    (not (inserted yellow))

    (depends-on orange gray)
    (depends-on orange gray)
    (depends-on yellow orange)
    (depends-on yellow orange)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted orange)
      (inserted purple)
      (inserted yellow)
    )
  )
)
