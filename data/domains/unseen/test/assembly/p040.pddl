(define (problem assembly)
  (:domain assembly)

  (:objects
    blue green pink purple
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright green)
    (is-upright pink)
    (is-upright purple)
    (not (inserted blue))
    (inserted green)
    (inserted pink)
    (inserted purple)

    (depends-on blue green)
    (depends-on blue green)
    (depends-on pink blue)
    (depends-on pink blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted green)
      (inserted pink)
      (inserted purple)
    )
  )
)
