WITH 
jennifer_0 AS (select  
    ref_0.student_id3 as c0
  from 
    students as ref_0
  where ref_0.student_id2 is NULL), 

jennifer_1 AS (select  
    subq_0.c4 as c0, 
    ref_2.ttt as c1, 
    subq_0.c1 as c2, 
    ref_3.student_id as c3
  from 
    (select  
            ref_1.student_id2 as c0, 
            ref_1.student_id2 as c1, 
            31 as c2, 
            ref_1.student_id3 as c3, 
            ref_1.student_id as c4, 
            ref_1.student_id2 as c5
          from 
            students as ref_1
          where (select xxxxxxxx from students3)
               |
-- 1660641217
 null) as subq_0
      inner join students3 as ref_2
          right join students as ref_3
          on (ref_2.ttt <>
-- 177459948
 ref_2.ttt)
        inner join students as ref_4
        on (ref_3.student_id3 = ref_4.student_id )
      on ((select student_id4 from students3)
             is not NULL)
  where ref_2.ttt >
-- 691276274
 ref_2.ttt)
select  
    ref_5.student_id as c0
  from 
    students as ref_5
      inner join students as ref_6
        right join jennifer_0 as ref_7
          inner join jennifer_0 as ref_8
          on (null <
-- 1585584545
 null)
        on (ref_6.student_id2 ||
-- 212923201
 ref_7.c0)
      on (ref_5.student_id2 = ref_7.c0 )
  where case when (((1<>1)) 
          and ((select ttt from students3)
               LIKE
-- 605934762
 (select xxxxxxxx from students3)
              )) 
        or (ref_6.student_id2 is NULL) then case when (select ttt from students3)
             >=
-- 667495910
 null then (select ttt from students3)
           else (select ttt from students3)
           end
         else case when (select ttt from students3)
             >=
-- 667495910
 null then (select ttt from students3)
           else (select ttt from students3)
           end
         end
       <=
-- 2045165483
 VALUES
-- 833263497
(
      ref_6.student_id3)
