(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray pink purple
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright gray)
    (not (is-upright pink))
    (is-upright purple)
    (inserted blue)
    (inserted gray)
    (not (inserted pink))
    (inserted purple)

    (depends-on blue gray)
    (depends-on blue gray)
    (depends-on pink gray)
    (depends-on pink gray)
    (depends-on purple pink)
    (depends-on purple pink)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted pink)
      (inserted purple)
    )
  )
)
