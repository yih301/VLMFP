(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray pink purple yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright gray)
    (is-upright pink)
    (is-upright purple)
    (is-upright yellow)
    (inserted blue)
    (inserted gray)
    (inserted pink)
    (not (inserted purple))
    (inserted yellow)

    (depends-on gray blue)
    (depends-on gray blue)
    (depends-on pink blue)
    (depends-on pink blue)
    (depends-on yellow gray)
    (depends-on yellow gray)
    (depends-on purple gray)
    (depends-on purple gray)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
