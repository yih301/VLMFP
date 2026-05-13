(define (problem assembly)
  (:domain assembly)

  (:objects
    gray pink red
  )

  (:init
    (arm-empty)

    (is-upright gray)
    (not (is-upright pink))
    (is-upright red)
    (inserted gray)
    (not (inserted pink))
    (inserted red)

    (depends-on gray red)
    (depends-on gray red)
    (depends-on pink gray)
    (depends-on pink gray)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted pink)
      (inserted red)
    )
  )
)
