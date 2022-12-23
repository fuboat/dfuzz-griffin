WITH 
jennifer_0 AS (select  
    (select student_id2 from students)
       as c0
  from 
    (select  
          coalesce(ref_0.ttt,
            ref_0.ttt) as c0, 
          coalesce(ref_0.ttt,
            ref_0.ttt) as c1
        from 
          students3 as ref_0
        where ref_0.student_id4 ^
-- 452456682
 ref_0.student_id4) as subq_0
  where subq_0.c0 /
-- 771151432
 case when subq_0.c0 is NULL then coalesce(case when (select xxxxxxxx from students3)
               ||
-- 1388803074
 (select student_id from students)
               then (select student_id from students)
             else (select student_id from students)
             end
          ,
        91) else coalesce(case when (select xxxxxxxx from students3)
               ||
-- 1388803074
 (select student_id from students)
               then (select student_id from students)
             else (select student_id from students)
             end
          ,
        91) end
      ), 

jennifer_1 AS (select  
    ref_1.xxxxxxxx as c0, 
    ref_1.student_id4 as c1, 
    ref_1.student_id4 as c2
  from 
    students3 as ref_1
  where ref_1.ttt *
-- 378409503
 ref_1.student_id4), 

jennifer_2 AS (select  
    subq_2.c0 as c0, 
    subq_2.c1 as c1
  from 
    (select  
            (select student_id3 from students)
               as c0, 
            ref_2.student_id4 as c1, 
            ref_2.xxxxxxxx as c2, 
            ref_2.student_id4 as c3
          from 
            students3 as ref_2
          where ref_2.xxxxxxxx &
-- 1036140795
 ref_2.xxxxxxxx) as subq_1
      inner join (select  
            ref_3.student_id4 as c0, 
            ref_3.xxxxxxxx as c1
          from 
            students3 as ref_3
          where ref_3.student_id4 &&
-- 1194953865
 null) as subq_2
      on (subq_1.c3 is not NULL)
  where subq_1.c0 =
-- 296864819
 nullif(null,
      case when subq_2.c1 &
-- 1036140795
 subq_2.c1 then null else null end
        ))
select  
    ref_7.student_id4 as c0
  from 
    jennifer_0 as ref_4
      inner join jennifer_2 as ref_5
            left join jennifer_2 as ref_6
            on (ref_6.c1 is not NULL)
          inner join students3 as ref_7
          on (ref_5.c1 = ref_7.xxxxxxxx )
        right join students as ref_8
          inner join jennifer_0 as ref_9
          on ((select ttt from students3)
                 <=
-- 889023311
 ref_8.student_id2)
        on (ref_7.student_id4 = ref_8.student_id )
      on (ref_4.c0 = ref_9.c0 )
  where ref_7.ttt ^
-- 1190668363
 ref_7.xxxxxxxx
