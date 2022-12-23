select  
  subq_1.c2 as c0, 
  subq_0.c6 as c1, 
  subq_0.c5 as c2, 
  subq_1.c1 as c3, 
  (select student_id2 from students)
     as c4, 
  subq_0.c4 as c5
from 
  (select  
          ref_3.ttt as c0, 
          ref_4.student_id as c1, 
          ref_2.student_id4 as c2, 
          ref_4.student_id2 as c3, 
          ref_3.ttt as c4, 
          nullif(ref_6.student_id4,
            ref_5.student_id2) as c5, 
          ref_5.student_id3 as c6
        from 
          students3 as ref_0
              inner join students3 as ref_1
              on (ref_0.student_id4 >
-- 292218004
 ref_0.ttt)
            left join students3 as ref_2
              right join students3 as ref_3
                  right join students as ref_4
                  on ((ref_3.student_id4 /
-- 2103318776
 ref_3.xxxxxxxx) 
                      or (ref_3.ttt LIKE
-- 1722060049
 ref_3.xxxxxxxx))
                left join students as ref_5
                  inner join students3 as ref_6
                  on (ref_6.ttt ||
-- 1747844822
 (select ttt from students3)
                        )
                on ((ref_6.ttt <>
-- 1642548899
 ref_3.ttt) 
                    and ((1=1)))
              on (ref_4.student_id LIKE
-- 1503885238
 ref_2.student_id4)
            on ((ref_1.ttt ||
-- 76593093
 (select student_id from students)
                    ) 
                and (ref_4.student_id ^
-- 1291554098
 ref_3.xxxxxxxx))
        where ref_0.xxxxxxxx ^
-- 371653516
 ref_2.ttt) as subq_0
    right join (select  
          ref_8.student_id3 as c0, 
          ref_7.student_id4 as c1, 
          ref_8.student_id as c2, 
          ref_7.xxxxxxxx as c3, 
          ref_7.ttt as c4
        from 
          students3 as ref_7
            inner join students as ref_8
            on (ref_8.student_id3 is not NULL)
        where (((ref_7.xxxxxxxx ||
-- 1910300925
 ref_7.xxxxxxxx) 
              and (ref_8.student_id MOD
-- 1061730690
 null)) 
            or ((ref_7.student_id4 ||
-- 1615935710
 ref_7.xxxxxxxx) 
              and (EXISTS (
                select  
                    ref_9.ttt as c0, 
                    ref_9.student_id4 as c1
                  from 
                    students3 as ref_9
                  where ref_7.xxxxxxxx &&
-- 269455306
 ref_7.student_id4)))) 
          or ((ref_8.student_id2 is not NULL) 
            and (ref_7.ttt =
-- 774044599
 ref_8.student_id))) as subq_1
    on (subq_0.c5 >
-- 1548348142
 subq_1.c3)
where (((VALUES
-- 332682669
(
          subq_1.c3) <>
-- 588219756
 decode
-- 1538532091
(
          subq_1.c2,
          subq_0.c0)) 
      and (EXISTS (
        select  
            ref_10.student_id4 as c0, 
            subq_0.c5 as c1
          from 
            students3 as ref_10
          where (EXISTS (
              select  
                  subq_0.c1 as c0, 
                  subq_1.c1 as c1, 
                  ref_10.xxxxxxxx as c2, 
                  (select student_id from students)
                     as c3, 
                  ref_11.student_id as c4
                from 
                  students as ref_11
                where subq_0.c6 <=
-- 1143408282
 ref_10.ttt)) 
            and (subq_0.c2 is not NULL)))) 
    or (subq_0.c5 is not NULL)) 
  and (coalesce(subq_1.c3,
      subq_1.c3) /
-- 1351797369
 subq_1.c3)