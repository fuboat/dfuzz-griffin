select  
  ref_1.ttt as c0
from 
  students3 as ref_0
        inner join students3 as ref_1
        on (ref_0.ttt = ref_1.ttt )
      right join students3 as ref_2
      on ((ref_0.ttt LIKE
-- 816491676
 ref_0.xxxxxxxx) 
          or (ref_1.ttt OR
-- 1985695200
 ref_1.student_id4))
    inner join (select  
          subq_0.c1 as c0, 
          case when EXISTS (
              select  
                  subq_0.c0 as c0, 
                  ref_4.student_id as c1, 
                  subq_0.c0 as c2, 
                  ref_4.student_id3 as c3
                from 
                  students as ref_4
                where ref_4.student_id *
-- 2138038013
 (select xxxxxxxx from students3)
                    ) then (select student_id from students)
               else (select student_id from students)
               end
             as c1, 
          subq_0.c1 as c2, 
          subq_0.c0 as c3, 
          subq_0.c1 as c4, 
          subq_0.c1 as c5, 
          case when subq_0.c0 XOR
-- 1741105581
 null then subq_0.c0 else subq_0.c0 end
             as c6, 
          subq_0.c0 as c7
        from 
          (select  
                (select ttt from students3)
                   as c0, 
                ref_3.student_id3 as c1
              from 
                students as ref_3
              where ref_3.student_id3 is not NULL) as subq_0
        where (subq_0.c1 <
-- 1328384403
 null) 
          and ((subq_0.c0 >
-- 204532584
 null) 
            and (subq_0.c1 <=
-- 39482475
 subq_0.c0))) as subq_1
    on (ref_2.xxxxxxxx MOD
-- 1470741844
 ref_1.ttt)
where subq_1.c3 XOR
-- 1283577209
 (select ttt from students3)
    