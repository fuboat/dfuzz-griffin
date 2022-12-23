select  
  ref_6.student_id as c0, 
  FORMAT
-- 1483978543
(
    ref_6.student_id2,
    ref_5.ttt) as c1, 
  subq_1.c2 as c2, 
  subq_1.c0 as c3, 
  ref_7.xxxxxxxx as c4
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id3 as c1
        from 
          students as ref_0
        where ref_0.student_id2 is NULL) as subq_0
    inner join (select  
            ref_3.student_id as c0, 
            ref_1.student_id3 as c1, 
            ref_1.student_id2 as c2
          from 
            students as ref_1
              left join students as ref_2
                right join students as ref_3
                on ((1=1))
              on ((select xxxxxxxx from students3)
                     !=
-- 1971428778
 ref_2.student_id)
          where ref_3.student_id XOR
-- 98121633
 (select ttt from students3)
              ) as subq_1
      inner join students3 as ref_4
              inner join students3 as ref_5
              on (ref_5.student_id4 &
-- 1633066900
 ref_4.ttt)
            inner join students as ref_6
            on ((ref_5.ttt is not NULL) 
                or ((ref_4.xxxxxxxx *
-- 1371866799
 ref_4.xxxxxxxx) 
                  and ((1<>1))))
          inner join students3 as ref_7
          on (ref_5.ttt !=
-- 346034021
 null)
        right join students3 as ref_8
        on ((ref_4.xxxxxxxx ^
-- 1865463985
 40) 
            or ((1=1)))
      on ((ref_6.student_id is NULL) 
          and (ref_7.student_id4 ||
-- 482475720
 subq_1.c0))
    on (VALUES
-- 1296658550
(
          ref_5.xxxxxxxx) MOD
-- 407388285
 case when ref_7.ttt &&
-- 327350406
 ref_4.xxxxxxxx then ref_6.student_id3 else ref_6.student_id3 end
          )
where EXISTS (
  select  
      subq_1.c0 as c0, 
      DAYOFWEEK
-- 1282415798
(
        subq_2.c2) as c1, 
      ref_7.student_id4 as c2, 
      ref_6.student_id3 as c3, 
      ref_4.ttt as c4, 
      ref_4.xxxxxxxx as c5, 
      ref_8.ttt as c6, 
      ref_5.student_id4 as c7, 
      ref_6.student_id3 as c8, 
      93 as c9
    from 
      (select  
            5 as c0, 
            ref_9.student_id2 as c1, 
            ref_9.student_id3 as c2, 
            subq_1.c0 as c3
          from 
            students as ref_9
          where ref_5.xxxxxxxx &&
-- 1579475393
 subq_0.c0) as subq_2
    where ref_5.xxxxxxxx /
-- 1880889181
 ref_5.xxxxxxxx)