(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray pink purple
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright gray)
    (is-upright pink)
    (is-upright purple)
    (inserted blue)
    (inserted gray)
    (not (inserted pink))
    (inserted purple)

    (depends-on gray blue)
    (depends-on gray blue)
    (depends-on pink gray)
    (depends-on pink gray)
    (depends-on purple blue)
    (depends-on purple blue)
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
