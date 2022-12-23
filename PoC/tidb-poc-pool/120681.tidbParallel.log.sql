select  
  subq_1.c0 as c0
from 
  (select  
            86 as c0, 
            ref_0.xxxxxxxx as c1, 
            ref_0.student_id4 as c2
          from 
            students3 as ref_0
          where ref_0.xxxxxxxx |
-- 488059543
 (select xxxxxxxx from students3)
              ) as subq_0
      left join (select  
            ref_1.xxxxxxxx as c0, 
            ref_1.student_id4 as c1, 
            ref_1.student_id4 as c2, 
            (select xxxxxxxx from students3)
               as c3, 
            98 as c4, 
            ref_1.ttt as c5
          from 
            students3 as ref_1
          where ((1<>1)) 
            or (ref_1.xxxxxxxx %
-- 526055435
 ref_1.student_id4)) as subq_1
      on (subq_1.c2 !=
-- 2115393921
 subq_1.c5)
    left join students as ref_2
            inner join students3 as ref_3
            on ((ref_3.ttt AND
-- 487609464
 ref_3.xxxxxxxx) 
                or ((ref_3.ttt *
-- 185402260
 ref_3.student_id4) 
                  and (((1<>1)) 
                    and (ref_3.ttt |
-- 574027320
 (select ttt from students3)
                        ))))
          inner join students as ref_4
            inner join students3 as ref_5
            on (ref_5.xxxxxxxx ^
-- 212923201
 ref_4.student_id)
          on (((1=1)) 
              and (ref_3.xxxxxxxx >=
-- 641888835
 ref_5.xxxxxxxx))
        right join (select  
              ref_6.student_id3 as c0
            from 
              students as ref_6
            where (((null /
-- 1410151948
 ref_6.student_id) 
                  and ((ref_6.student_id >
-- 1872469679
 (select xxxxxxxx from students3)
                        ) 
                    or ((select ttt from students3)
                         &&
-- 1630692812
 ref_6.student_id2))) 
                and (null &&
-- 968728872
 (select xxxxxxxx from students3)
                    )) 
              or (ref_6.student_id is not NULL)) as subq_2
        on (((1<>1)) 
            and (((1=1)) 
              and ((EXISTS (
                  select  
                      ref_7.student_id as c0, 
                      ref_7.student_id2 as c1, 
                      ref_3.xxxxxxxx as c2, 
                      ref_2.student_id3 as c3
                    from 
                      students as ref_7
                    where (1<>1))) 
                or (ref_3.xxxxxxxx *
-- 1490865220
 ref_5.xxxxxxxx))))
      inner join students3 as ref_8
      on (ref_3.xxxxxxxx AND
-- 2126925575
 nullif(ref_4.student_id2,
            ref_2.student_id3))
    on (ref_5.student_id4 =
-- 1805620848
 subq_1.c1)
where VALUES
-- 1184726823
(
    subq_1.c4) *
-- 1445913373
 ref_4.student_id3