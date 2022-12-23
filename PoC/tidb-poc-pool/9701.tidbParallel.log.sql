select  
  subq_0.c3 as c0, 
  subq_0.c2 as c1, 
  JSON_MERGE_PRESERVE
-- 457384564
(
    case when EXISTS (
        select  
            ref_8.student_id as c0, 
            ref_8.student_id3 as c1, 
            subq_0.c1 as c2, 
            (select student_id3 from students)
               as c3, 
            subq_0.c0 as c4, 
            ref_8.student_id as c5, 
            subq_0.c1 as c6, 
            ref_8.student_id3 as c7, 
            ref_8.student_id3 as c8, 
            subq_0.c5 as c9, 
            ref_8.student_id as c10, 
            ref_8.student_id as c11, 
            ref_8.student_id3 as c12
          from 
            students as ref_8
          where ((select xxxxxxxx from students3)
                 ^
-- 169916240
 (select xxxxxxxx from students3)
                ) 
            and (ref_8.student_id3 XOR
-- 1667134136
 null)) then case when 18 |
-- 1799906078
 null then JSON_LENGTH
-- 1159877624
(
          null,
          (select xxxxxxxx from students3)
            ) else JSON_LENGTH
-- 1159877624
(
          null,
          (select xxxxxxxx from students3)
            ) end
         else case when 18 |
-- 1799906078
 null then JSON_LENGTH
-- 1159877624
(
          null,
          (select xxxxxxxx from students3)
            ) else JSON_LENGTH
-- 1159877624
(
          null,
          (select xxxxxxxx from students3)
            ) end
         end
      ,
    JSON_OBJECT
-- 498858054
(
      subq_0.c3,
      null)) as c2, 
  subq_0.c0 as c3, 
  subq_0.c2 as c4, 
  subq_0.c3 as c5, 
  subq_0.c5 as c6
from 
  (select  
        ref_7.student_id as c0, 
        ref_6.student_id4 as c1, 
        ref_6.student_id4 as c2, 
        75 as c3, 
        ref_1.student_id4 as c4, 
        71 as c5
      from 
        students as ref_0
            inner join students3 as ref_1
                left join students as ref_2
                on (ref_1.xxxxxxxx is NULL)
              left join students3 as ref_3
              on (EXISTS (
                  select  
                      ref_2.student_id as c0, 
                      (select student_id4 from students3)
                         as c1, 
                      ref_2.student_id2 as c2, 
                      ref_1.xxxxxxxx as c3, 
                      ref_3.xxxxxxxx as c4, 
                      ref_3.ttt as c5, 
                      ref_3.ttt as c6, 
                      ref_1.student_id4 as c7
                    from 
                      students3 as ref_4
                    where (((1<>1)) 
                        or (ref_4.student_id4 &&
-- 376358898
 (select xxxxxxxx from students3)
                            )) 
                      or (ref_1.student_id4 is not NULL)))
            on (ref_0.student_id3 = ref_3.student_id4 )
          left join students3 as ref_5
              left join students3 as ref_6
              on (ref_5.xxxxxxxx = ref_6.xxxxxxxx )
            left join students as ref_7
            on (ref_7.student_id3 >
-- 328958449
 ref_6.student_id4)
          on (ref_2.student_id3 = ref_6.student_id4 )
      where ref_3.ttt LIKE
-- 1646400734
 ref_0.student_id) as subq_0
where case when subq_0.c3 is not NULL then json_object
-- 410148839
(
      case when nullif((select ttt from students3)
              ,
            (select ttt from students3)
              ) LIKE
-- 1953044687
 JSON_MERGE_PRESERVE
-- 581296002
(
            null,
            null) then null else null end
        ,
      subq_0.c3) else json_object
-- 410148839
(
      case when nullif((select ttt from students3)
              ,
            (select ttt from students3)
              ) LIKE
-- 1953044687
 JSON_MERGE_PRESERVE
-- 581296002
(
            null,
            null) then null else null end
        ,
      subq_0.c3) end
     >
-- 94154073
 coalesce(case when subq_0.c0 /
-- 914576914
 null then nullif((select ttt from students3)
          ,
        null) else nullif((select ttt from students3)
          ,
        null) end
      ,
    nullif(VALUES
-- 709248977
(
        subq_0.c5),
      null))