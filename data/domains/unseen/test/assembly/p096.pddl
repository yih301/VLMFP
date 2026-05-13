(define (problem assembly)
  (:domain assembly)

  (:objects
    gray orange pink
  )

  (:init
    (arm-empty)

    (is-upright gray)
    (is-upright orange)
    (not (is-upright pink))
    (inserted gray)
    (inserted orange)
    (not (inserted pink))

    (depends-on gray orange)
    (depends-on gray orange)
    (depends-on pink gray)
    (depends-on pink gray)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted orange)
      (inserted pink)
    )
  )
)
