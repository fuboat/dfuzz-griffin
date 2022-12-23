WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c1 as c1, 
    subq_0.c1 as c2, 
    subq_0.c0 as c3, 
    subq_0.c3 as c4, 
    subq_0.c0 as c5, 
    42 as c6, 
    nullif(case when null >=
-- 789797141
 80 then (select student_id4 from students3)
           else (select student_id4 from students3)
           end
        ,
      (select student_id4 from students3)
        ) as c7, 
    subq_0.c1 as c8, 
    subq_0.c0 as c9, 
    subq_0.c2 as c10, 
    subq_0.c0 as c11, 
    subq_0.c1 as c12, 
    subq_0.c3 as c13, 
    subq_0.c2 as c14, 
    subq_0.c0 as c15
  from 
    (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id3 as c1, 
          ref_1.student_id as c2, 
          ref_1.student_id2 as c3
        from 
          students3 as ref_0
            left join students as ref_1
            on ((ref_1.student_id is NULL) 
                and (ref_0.ttt ^
-- 1443908254
 ref_1.student_id2))
        where ref_0.student_id4 is not NULL) as subq_0
  where abs
-- 1541618460
(
      case when (select ttt from students3)
             OR
-- 1326254146
 case when subq_0.c3 |
-- 1518390646
 null then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             then null else null end
        ) <=
-- 1498664542
 coalesce(null,
      VALUES
-- 928939951
(
        subq_0.c2))), 

jennifer_1 AS (select  
    ref_2.student_id as c0, 
    ref_2.student_id as c1, 
    case when ((1=1)) 
        or (ref_2.student_id MOD
-- 1316819339
 ref_2.student_id3) then ref_2.student_id else ref_2.student_id end
       as c2, 
    ref_2.student_id as c3, 
    nullif((select student_id2 from students)
        ,
      (select student_id4 from students3)
        ) as c4
  from 
    students as ref_2
  where case when case when ref_2.student_id2 ||
-- 827910825
 (select ttt from students3)
               then ref_2.student_id else ref_2.student_id end
           =
-- 1221216242
 (select xxxxxxxx from students3)
           then case when (select xxxxxxxx from students3)
             ||
-- 557878660
 (select xxxxxxxx from students3)
             then null else null end
         else case when (select xxxxxxxx from students3)
             ||
-- 557878660
 (select xxxxxxxx from students3)
             then null else null end
         end
       ^
-- 38267737
 JSON_EXTRACT
-- 1277150859
(
      case when ref_2.student_id %
-- 195958573
 (select ttt from students3)
             then null else null end
        ,
      case when (select xxxxxxxx from students3)
             <=
-- 157840563
 coalesce((select ttt from students3)
              ,
            (select ttt from students3)
              ) then case when ((select xxxxxxxx from students3)
                 MOD
-- 1226064959
 null) 
            or (null %
-- 1341300260
 (select xxxxxxxx from students3)
                ) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           else case when ((select xxxxxxxx from students3)
                 MOD
-- 1226064959
 null) 
            or (null %
-- 1341300260
 (select xxxxxxxx from students3)
                ) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           end
        ))
select  
    ref_4.c3 as c0
  from 
    students as ref_3
        inner join jennifer_0 as ref_4
        on (ref_3.student_id = ref_4.c0 )
      inner join students3 as ref_5
        inner join (select  
              ref_6.student_id3 as c0, 
              ref_6.student_id3 as c1, 
              ref_6.student_id2 as c2, 
              ref_6.student_id as c3, 
              ref_6.student_id as c4, 
              ref_6.student_id3 as c5
            from 
              students as ref_6
            where (select xxxxxxxx from students3)
                 >=
-- 789797141
 ref_6.student_id2) as subq_1
        on (subq_1.c3 *
-- 754975230
 subq_1.c3)
      on (ref_4.c15 = subq_1.c0 )
  where ref_5.xxxxxxxx <=
-- 431212037
 ref_5.xxxxxxxx
