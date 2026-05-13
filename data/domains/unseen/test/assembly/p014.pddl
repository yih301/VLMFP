(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray green orange purple yellow
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (not (is-upright gray))
    (is-upright green)
    (is-upright orange)
    (not (is-upright purple))
    (not (is-upright yellow))
    (not (inserted blue))
    (not (inserted gray))
    (not (inserted green))
    (inserted orange)
    (not (inserted purple))
    (not (inserted yellow))

    (depends-on green purple)
    (depends-on green purple)
    (depends-on purple blue)
    (depends-on purple blue)
    (depends-on yellow purple)
    (depends-on yellow purple)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted green)
      (inserted orange)
      (inserted purple)
      (inserted yellow)
    )
  )
)
