(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray orange pink purple yellow
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (not (is-upright gray))
    (not (is-upright orange))
    (is-upright pink)
    (is-upright purple)
    (is-upright yellow)
    (not (inserted blue))
    (not (inserted gray))
    (not (inserted orange))
    (not (inserted pink))
    (inserted purple)
    (not (inserted yellow))

    (depends-on blue orange)
    (depends-on blue orange)
    (depends-on gray pink)
    (depends-on gray pink)
    (depends-on pink orange)
    (depends-on pink orange)
    (depends-on purple gray)
    (depends-on purple gray)
    (depends-on yellow pink)
    (depends-on yellow pink)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted orange)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
