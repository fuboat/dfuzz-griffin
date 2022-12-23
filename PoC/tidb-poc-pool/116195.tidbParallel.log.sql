select  
  nullif(ref_1.student_id3,
    subq_0.c5) as c0, 
  subq_0.c1 as c1, 
  FORMAT
-- 2053607561
(
    COALESCE
-- 1744133252
(
      case when EXISTS (
          select  
              subq_0.c1 as c0, 
              ref_2.ttt as c1
            from 
              students3 as ref_2
            where ((1=1)) 
              or ((1<>1))) then nullif(case when subq_0.c2 &
-- 595379000
 (select ttt from students3)
                 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ,
          null) else nullif(case when subq_0.c2 &
-- 595379000
 (select ttt from students3)
                 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ,
          null) end
        ,
      null),
    subq_0.c7) as c2, 
  ref_1.student_id2 as c3, 
  (select student_id3 from students)
     as c4, 
  subq_0.c8 as c5
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id3 as c2, 
          ref_0.student_id3 as c3, 
          69 as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id as c7, 
          ref_0.student_id as c8, 
          ref_0.student_id as c9, 
          43 as c10, 
          ref_0.student_id as c11
        from 
          students as ref_0
        where ref_0.student_id3 is NULL) as subq_0
    right join students as ref_1
    on (subq_0.c9 = ref_1.student_id )
where (case when VALUES
-- 671058137
(
          subq_0.c2) ^
-- 12735911
 subq_0.c8 then nullif(null,
        case when null XOR
-- 111953317
 (select xxxxxxxx from students3)
               then null else null end
          ) else nullif(null,
        case when null XOR
-- 111953317
 (select xxxxxxxx from students3)
               then null else null end
          ) end
       LIKE
-- 165231016
 (select xxxxxxxx from students3)
      ) 
  or (subq_0.c11 is not NULL)