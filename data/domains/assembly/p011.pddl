(define (problem assembly)
  (:domain assembly)

  (:objects
    gray orange pink red
  )

  (:init
    (arm-empty)

    (not (is-upright gray))
    (is-upright orange)
    (is-upright pink)
    (is-upright red)
    (not (inserted gray))
    (inserted orange)
    (inserted pink)
    (inserted red)

    (depends-on gray pink)
    (depends-on gray pink)
    (depends-on orange red)
    (depends-on orange red)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted orange)
      (inserted pink)
      (inserted red)
    )
  )
)
