(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray green orange pink purple yellow
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright gray)
    (is-upright green)
    (not (is-upright orange))
    (is-upright pink)
    (is-upright purple)
    (not (is-upright yellow))
    (not (inserted blue))
    (inserted gray)
    (not (inserted green))
    (not (inserted orange))
    (inserted pink)
    (not (inserted purple))
    (not (inserted yellow))

    (depends-on blue gray)
    (depends-on blue gray)
    (depends-on yellow orange)
    (depends-on yellow orange)
    (depends-on pink orange)
    (depends-on pink orange)
    (depends-on purple blue)
    (depends-on purple blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted green)
      (inserted orange)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
