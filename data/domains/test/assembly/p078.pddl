(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray orange pink purple yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright gray)
    (not (is-upright orange))
    (is-upright pink)
    (not (is-upright purple))
    (is-upright yellow)
    (not (inserted blue))
    (not (inserted gray))
    (not (inserted orange))
    (not (inserted pink))
    (not (inserted purple))
    (inserted yellow)

    (depends-on blue gray)
    (depends-on blue gray)
    (depends-on gray orange)
    (depends-on gray orange)
    (depends-on pink blue)
    (depends-on pink blue)
    (depends-on purple orange)
    (depends-on purple orange)
    (depends-on yellow gray)
    (depends-on yellow gray)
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
