(define (problem assembly)
  (:domain assembly)

  (:objects
    blue green pink purple red
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright green)
    (is-upright pink)
    (is-upright purple)
    (is-upright red)
    (not (inserted blue))
    (inserted green)
    (not (inserted pink))
    (not (inserted purple))
    (inserted red)

    (depends-on blue green)
    (depends-on blue green)
    (depends-on pink green)
    (depends-on pink green)
    (depends-on purple green)
    (depends-on purple green)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted green)
      (inserted pink)
      (inserted purple)
      (inserted red)
    )
  )
)
