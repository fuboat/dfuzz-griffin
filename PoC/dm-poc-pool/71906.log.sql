WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          56 as c0, 
          case when EXISTS (
              select  
                  ref_0.xxxxxxxx as c0
                from 
                  students3 as ref_1
                where (select student_id from students)
                     LIKE
-- 840359045
 ref_0.xxxxxxxx) then 87 else 87 end
             as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.xxxxxxxx as c3, 
          ref_0.xxxxxxxx as c4, 
          ref_0.xxxxxxxx as c5, 
          ref_0.xxxxxxxx as c6
        from 
          students3 as ref_0
        where (select student_id from students)
             <
-- 1374193635
 59) as subq_0
  where case when subq_0.c1 >=
-- 936679497
 4 then case when 13 is not NULL then subq_0.c1 else subq_0.c1 end
         else case when 13 is not NULL then subq_0.c1 else subq_0.c1 end
         end
       ==
-- 1171538404
 subq_0.c1)
select  
    subq_2.c1 as c0
  from 
    (select  
            ref_3.student_id2 as c0, 
            ref_3.student_id3 as c1, 
            (select student_id from students)
               as c2, 
            ref_3.student_id as c3, 
            ref_3.student_id as c4, 
            ref_2.student_id2 as c5, 
            (select xxxxxxxx from students3)
               as c6, 
            ref_3.student_id3 as c7, 
            ref_2.student_id3 as c8
          from 
            students as ref_2
              right join students as ref_3
              on (ref_3.student_id LIKE
-- 840359045
 (select xxxxxxxx from students3)
                    )
          where (ref_3.student_id MOD
-- 953872115
 ref_3.student_id2) 
            and (EXISTS (
              select  
                  ref_2.student_id as c0, 
                  ref_3.student_id2 as c1, 
                  ref_4.c0 as c2, 
                  ref_4.c0 as c3, 
                  ref_3.student_id2 as c4, 
                  ref_3.student_id2 as c5
                from 
                  jennifer_0 as ref_4
                where (select xxxxxxxx from students3)
                     LIKE
-- 1652682755
 cast(null as TEXT)))) as subq_1
      right join (select  
            ref_5.xxxxxxxx as c0, 
            ref_5.xxxxxxxx as c1
          from 
            students3 as ref_5
          where (1<>1)) as subq_2
      on (subq_1.c3 !=
-- 518591703
 subq_1.c2)
  where subq_1.c5 MOD
-- 953872115
 subq_1.c2
