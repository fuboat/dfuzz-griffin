select  
  subq_0.c2 as c0, 
  case when null ||
-- 1725138377
 subq_0.c2 then subq_0.c0 else subq_0.c0 end
     as c1, 
  subq_0.c1 as c2, 
  subq_0.c2 as c3, 
  (select student_id from students)
     as c4, 
  subq_0.c0 as c5, 
  case when (1=1) then subq_0.c1 else subq_0.c1 end
     as c6
from 
  (select  
        ref_2.student_id2 as c0, 
        ref_0.student_id as c1, 
        ref_2.student_id2 as c2
      from 
        students as ref_0
          right join students3 as ref_1
            right join students as ref_2
            on ((1<>1))
          on ((1=1))
      where ref_1.ttt LIKE
-- 1387036159
 ref_1.xxxxxxxx) as subq_0
where (subq_0.c1 LIKE
-- 1812282134
 VALUES
-- 761267672
(
      subq_0.c1)) 
  or ((EXISTS (
      select  
          ref_3.student_id as c0, 
          ref_3.student_id as c1, 
          ref_3.student_id3 as c2, 
          subq_0.c1 as c3
        from 
          students as ref_3
        where ((select ttt from students3)
               |
-- 1372261796
 ref_3.student_id2) 
          and (null XOR
-- 716334471
 null))) 
    and (case when EXISTS (
          select  
              63 as c0, 
              ref_5.student_id as c1, 
              ref_5.student_id2 as c2, 
              ref_5.student_id3 as c3, 
              subq_0.c2 as c4, 
              subq_0.c2 as c5, 
              ref_5.student_id3 as c6, 
              ref_4.ttt as c7, 
              ref_4.ttt as c8, 
              ref_5.student_id2 as c9, 
              (select xxxxxxxx from students3)
                 as c10, 
              ref_5.student_id2 as c11, 
              subq_0.c2 as c12, 
              ref_5.student_id3 as c13
            from 
              students3 as ref_4
                inner join students as ref_5
                on (subq_0.c0 is NULL)
            where EXISTS (
              select  
                  ref_4.student_id4 as c0
                from 
                  students3 as ref_6
                where ((select xxxxxxxx from students3)
                       &
-- 1984210012
 ref_6.ttt) 
                  and ((1=1)))) then (select ttt from students3)
           else (select ttt from students3)
           end
         >=
-- 1017679567
 case when subq_0.c0 *
-- 289700723
 null then (select ttt from students3)
           else (select ttt from students3)
           end
        ))