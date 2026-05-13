(define (problem assembly)
  (:domain assembly)

  (:objects
    gray orange red yellow
  )

  (:init
    (arm-empty)

    (not (is-upright gray))
    (is-upright orange)
    (is-upright red)
    (is-upright yellow)
    (not (inserted gray))
    (inserted orange)
    (inserted red)
    (inserted yellow)

    (depends-on gray red)
    (depends-on gray red)
    (depends-on yellow gray)
    (depends-on yellow gray)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted orange)
      (inserted red)
      (inserted yellow)
    )
  )
)
