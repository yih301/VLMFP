(define (problem assembly)
  (:domain assembly)

  (:objects
    gray pink
  )

  (:init
    (arm-empty)

    (not (is-upright gray))
    (is-upright pink)
    (not (inserted gray))
    (inserted pink)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted pink)
    )
  )
)
