WITH 
jennifer_0 AS (select  
    ref_0.student_id4 as c0, 
    ref_0.xxxxxxxx as c1, 
    ref_0.ttt as c2, 
    ref_0.student_id4 as c3, 
    ref_0.ttt as c4, 
    ref_0.ttt as c5, 
    ref_0.student_id4 as c6, 
    ref_0.xxxxxxxx as c7, 
    ref_0.xxxxxxxx as c8
  from 
    students3 as ref_0
  where ref_0.student_id4 is not NULL), 

jennifer_1 AS (select  
    subq_1.c6 as c0
  from 
    (select  
          subq_0.c0 as c0, 
          subq_0.c0 as c1, 
          subq_0.c0 as c2, 
          subq_0.c0 as c3, 
          subq_0.c0 as c4, 
          subq_0.c0 as c5, 
          subq_0.c0 as c6, 
          subq_0.c0 as c7
        from 
          (select  
                ref_2.student_id as c0
              from 
                students3 as ref_1
                  inner join students as ref_2
                  on (ref_1.ttt is not NULL)
              where ref_1.xxxxxxxx <=
-- 1329044020
 ref_2.student_id3) as subq_0
        where (select ttt from students3)
             <=
-- 2097962404
 subq_0.c0) as subq_1
  where subq_1.c2 &
-- 1756996798
 case when case when (select student_id4 from students3)
               is not NULL then (select ttt from students3)
             else (select ttt from students3)
             end
           MOD
-- 812135661
 subq_1.c1 then case when null ||
-- 579159539
 null then case when subq_1.c4 is NULL then coalesce(null,
            null) else coalesce(null,
            null) end
           else case when subq_1.c4 is NULL then coalesce(null,
            null) else coalesce(null,
            null) end
           end
         else case when null ||
-- 579159539
 null then case when subq_1.c4 is NULL then coalesce(null,
            null) else coalesce(null,
            null) end
           else case when subq_1.c4 is NULL then coalesce(null,
            null) else coalesce(null,
            null) end
           end
         end
      )
select  
    ref_3.xxxxxxxx as c0, 
    case when coalesce(ref_3.xxxxxxxx,
          ref_4.xxxxxxxx) is not NULL then ref_3.student_id4 else ref_3.student_id4 end
       as c1, 
    ref_4.xxxxxxxx as c2, 
    ref_4.xxxxxxxx as c3
  from 
    students3 as ref_3
      right join students3 as ref_4
      on (ref_3.student_id4 XOR
-- 1413198849
 ref_4.xxxxxxxx)
  where ref_3.ttt >=
-- 37100227
 VALUES
-- 1240639467
(
      ref_4.student_id4)
