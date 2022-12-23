select  
  nullif(subq_0.c2,
    subq_2.c7) as c0, 
  ref_2.xxxxxxxx as c1
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_0.ttt as c1, 
            ref_0.student_id4 as c2
          from 
            students3 as ref_0
              inner join students3 as ref_1
              on (ref_0.ttt = ref_1.ttt )
          where ref_1.xxxxxxxx *
-- 670406819
 ref_0.xxxxxxxx) as subq_0
      inner join students3 as ref_2
      on (ref_2.ttt is not NULL)
    right join (select  
          subq_1.c1 as c0, 
          subq_1.c1 as c1, 
          subq_1.c1 as c2, 
          subq_1.c0 as c3, 
          (select ttt from students3)
             as c4, 
          subq_1.c1 as c5, 
          (select student_id3 from students)
             as c6, 
          subq_1.c1 as c7, 
          subq_1.c0 as c8, 
          subq_1.c0 as c9, 
          4 as c10, 
          subq_1.c1 as c11, 
          (select xxxxxxxx from students3)
             as c12, 
          subq_1.c1 as c13, 
          subq_1.c0 as c14, 
          subq_1.c1 as c15, 
          subq_1.c0 as c16, 
          subq_1.c0 as c17
        from 
          (select  
                ref_3.student_id2 as c0, 
                ref_3.student_id3 as c1
              from 
                students as ref_3
              where null <=
-- 2106356264
 (select student_id4 from students3)
                  ) as subq_1
        where case when 54 <
-- 125499895
 null then (select ttt from students3)
               else (select ttt from students3)
               end
             /
-- 1148830593
 null) as subq_2
    on (ref_2.xxxxxxxx = subq_2.c12 )
where case when VALUES
-- 96759867
(
        subq_2.c5) LIKE
-- 91464932
 ref_2.student_id4 then ref_2.student_id4 else ref_2.student_id4 end
     is NULL