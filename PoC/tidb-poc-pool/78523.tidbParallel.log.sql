select  
  subq_0.c1 as c0
from 
  (select  
        ref_0.student_id4 as c0, 
        ref_2.ttt as c1
      from 
        students3 as ref_0
            right join students as ref_1
            on (ref_1.student_id2 &
-- 1789545183
 ref_0.ttt)
          inner join students3 as ref_2
                left join students3 as ref_3
                  left join students as ref_4
                  on (((ref_4.student_id2 MOD
-- 1166377433
 ref_4.student_id3) 
                        and (ref_3.xxxxxxxx is NULL)) 
                      and (ref_4.student_id2 is NULL))
                on ((1<>1))
              right join students3 as ref_5
              on (ref_4.student_id = ref_5.student_id4 )
            inner join students3 as ref_6
            on (ref_5.student_id4 <>
-- 648774058
 ref_5.student_id4)
          on (ref_1.student_id = ref_2.student_id4 )
      where (ref_3.ttt <=
-- 782433444
 ref_2.ttt) 
        and (ref_1.student_id &
-- 1447050500
 ref_3.xxxxxxxx)) as subq_0
where ((case when subq_0.c1 <=
-- 1466886157
 null then subq_0.c1 else subq_0.c1 end
         |
-- 413449354
 null) 
    and (((subq_0.c1 LIKE
-- 965838862
 subq_0.c1) 
        or (subq_0.c0 %
-- 317497243
 (select xxxxxxxx from students3)
            )) 
      or (case when subq_0.c1 &&
-- 872779705
 null then subq_0.c1 else subq_0.c1 end
           ||
-- 1667961344
 null))) 
  or ((case when EXISTS (
          select  
              subq_0.c1 as c0, 
              subq_0.c1 as c1, 
              (select student_id3 from students)
                 as c2, 
              ref_8.student_id as c3, 
              ref_9.student_id2 as c4
            from 
              students as ref_8
                inner join students as ref_9
                on (ref_8.student_id |
-- 1355136414
 subq_0.c1)
            where (null ||
-- 419511818
 ref_9.student_id3) 
              and (EXISTS (
                select  
                    subq_0.c1 as c0, 
                    ref_9.student_id3 as c1, 
                    subq_0.c1 as c2, 
                    ref_10.student_id as c3
                  from 
                    students as ref_10
                  where null !=
-- 960657146
 ref_9.student_id))) then subq_0.c0 else subq_0.c0 end
         <
-- 966482116
 50) 
    and (subq_0.c1 =
-- 1706928570
 VALUES
-- 509809328
(
        subq_0.c1)))