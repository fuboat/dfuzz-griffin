select  
  (select student_id4 from students3)
     as c0, 
  subq_0.c3 as c1, 
  subq_0.c2 as c2, 
  subq_0.c8 as c3, 
  subq_0.c5 as c4, 
  subq_0.c7 as c5, 
  subq_0.c6 as c6
from 
  (select  
        ref_0.student_id as c0, 
        ref_2.student_id3 as c1, 
        ref_4.student_id3 as c2, 
        ref_4.student_id3 as c3, 
        nullif(ref_6.student_id3,
          ref_2.student_id) as c4, 
        ref_5.xxxxxxxx as c5, 
        ref_6.student_id as c6, 
        ref_1.student_id3 as c7, 
        ref_6.student_id2 as c8
      from 
        students as ref_0
              right join students as ref_1
                left join students as ref_2
                  inner join students3 as ref_3
                  on (ref_3.xxxxxxxx is NULL)
                on (ref_3.xxxxxxxx is NULL)
              on ((ref_3.xxxxxxxx MOD
-- 1609432971
 ref_0.student_id) 
                  or (ref_3.xxxxxxxx |
-- 162537392
 ref_3.ttt))
            right join students as ref_4
            on (ref_3.ttt =
-- 817051984
 ref_3.ttt)
          left join students3 as ref_5
            right join students as ref_6
              inner join students3 as ref_7
              on (ref_7.ttt !=
-- 1338231867
 ref_7.ttt)
            on ((1=1))
          on ((ref_2.student_id <=
-- 1950627365
 ref_3.student_id4) 
              or (ref_0.student_id2 is NULL))
      where (VALUES
-- 1210575274
(
            ref_2.student_id3) |
-- 1844934008
 ref_0.student_id) 
        and (ref_7.xxxxxxxx *
-- 1707132206
 ref_0.student_id)) as subq_0
where (EXISTS (
    select  
        subq_1.c0 as c0, 
        subq_1.c5 as c1, 
        subq_0.c4 as c2, 
        subq_1.c1 as c3, 
        subq_0.c2 as c4, 
        subq_0.c0 as c5, 
        subq_1.c2 as c6, 
        subq_0.c4 as c7, 
        nullif(subq_0.c8,
          subq_0.c7) as c8, 
        subq_0.c6 as c9, 
        subq_0.c8 as c10, 
        nullif(subq_0.c5,
          subq_0.c5) as c11
      from 
        (select  
              subq_0.c8 as c0, 
              subq_0.c0 as c1, 
              ref_8.student_id2 as c2, 
              subq_0.c2 as c3, 
              ref_8.student_id2 as c4, 
              subq_0.c5 as c5
            from 
              students as ref_8
            where subq_0.c2 !=
-- 48383758
 subq_0.c2) as subq_1
      where subq_1.c4 is NULL)) 
  or ((((subq_0.c2 is NULL) 
        or (subq_0.c5 *
-- 1707132206
 (select student_id from students)
            )) 
      and (subq_0.c5 <
-- 944614558
 subq_0.c5)) 
    or (right
-- 39681115
(
        case when subq_0.c5 /
-- 557465977
 subq_0.c2 then (select ttt from students3)
             else (select ttt from students3)
             end
          ,
        subq_0.c4) <=
-- 777902837
 null))