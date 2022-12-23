select  
  case when subq_0.c7 LIKE
-- 5814191
 null then subq_0.c1 else subq_0.c1 end
     as c0, 
  subq_0.c6 as c1, 
  subq_0.c7 as c2, 
  subq_0.c0 as c3, 
  subq_0.c1 as c4, 
  subq_0.c8 as c5, 
  subq_0.c2 as c6, 
  subq_0.c4 as c7, 
  case when ((((subq_0.c7 !=
-- 449631209
 (select ttt from students3)
                ) 
            and (subq_0.c7 MOD
-- 1771503883
 null)) 
          and ((select student_id4 from students3)
               is NULL)) 
        and (nullif(null,
            (select ttt from students3)
              ) >
-- 1193023162
 subq_0.c5)) 
      and (EXISTS (
        select  
            ref_5.xxxxxxxx as c0
          from 
            students as ref_4
              inner join students3 as ref_5
              on ((ref_5.xxxxxxxx is NULL) 
                  or ((ref_5.ttt *
-- 820660735
 ref_5.xxxxxxxx) 
                    and (EXISTS (
                      select  
                          90 as c0, 
                          ref_6.student_id3 as c1, 
                          ref_5.ttt as c2, 
                          (select xxxxxxxx from students3)
                             as c3
                        from 
                          students as ref_6
                        where (1=1)))))
          where (1<>1))) then subq_0.c2 else subq_0.c2 end
     as c8, 
  subq_0.c2 as c9, 
  subq_0.c4 as c10, 
  subq_0.c5 as c11, 
  subq_0.c4 as c12, 
  subq_0.c8 as c13, 
  subq_0.c3 as c14, 
  subq_0.c6 as c15, 
  subq_0.c8 as c16, 
  subq_0.c4 as c17, 
  subq_0.c8 as c18, 
  subq_0.c1 as c19, 
  subq_0.c1 as c20
from 
  (select  
        ref_3.student_id as c0, 
        ref_3.student_id as c1, 
        ref_3.student_id2 as c2, 
        ref_0.student_id4 as c3, 
        ref_3.student_id3 as c4, 
        ref_2.student_id4 as c5, 
        ref_3.student_id3 as c6, 
        ref_2.xxxxxxxx as c7, 
        ref_3.student_id2 as c8
      from 
        students3 as ref_0
              left join students as ref_1
              on (ref_0.student_id4 = ref_1.student_id )
            inner join students3 as ref_2
            on (ref_2.xxxxxxxx is not NULL)
          right join students as ref_3
          on ((ref_3.student_id3 AND
-- 1034941247
 ref_2.xxxxxxxx) 
              or (ref_3.student_id3 =
-- 226510302
 ref_2.xxxxxxxx))
      where ((ref_2.ttt is NULL) 
          and ((ref_1.student_id3 LIKE
-- 1435014241
 ref_2.xxxxxxxx) 
            and (ref_0.xxxxxxxx |
-- 408461159
 ref_2.xxxxxxxx))) 
        or (ref_2.ttt LIKE
-- 932074308
 ref_2.xxxxxxxx)) as subq_0
where (subq_0.c4 is NULL) 
  and ((subq_0.c7 >
-- 445173738
 VALUES
-- 1941110138
(
        subq_0.c7)) 
    or ((subq_0.c5 &
-- 2091037287
 subq_0.c7) 
      and (coalesce(null,
          (select ttt from students3)
            ) OR
-- 932163249
 subq_0.c6)))