(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray green pink purple yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright gray)
    (is-upright green)
    (is-upright pink)
    (is-upright purple)
    (not (is-upright yellow))
    (inserted blue)
    (not (inserted gray))
    (not (inserted green))
    (inserted pink)
    (not (inserted purple))
    (not (inserted yellow))

    (depends-on green blue)
    (depends-on green blue)
    (depends-on purple blue)
    (depends-on purple blue)
    (depends-on yellow purple)
    (depends-on yellow purple)
    (depends-on gray purple)
    (depends-on gray purple)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted green)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
