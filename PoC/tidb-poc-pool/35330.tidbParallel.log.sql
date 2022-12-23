WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0, 
    ref_0.student_id2 as c1, 
    (select student_id4 from students3)
       as c2, 
    ref_0.student_id as c3, 
    ref_0.student_id as c4, 
    ref_0.student_id as c5, 
    ref_0.student_id2 as c6, 
    nullif(ref_0.student_id2,
      ref_0.student_id) as c7, 
    ref_0.student_id2 as c8, 
    (select ttt from students3)
       as c9, 
    ref_0.student_id3 as c10, 
    ref_0.student_id3 as c11, 
    ref_0.student_id3 as c12, 
    ref_0.student_id as c13, 
    ref_0.student_id2 as c14
  from 
    students as ref_0
  where ref_0.student_id2 is not NULL), 

jennifer_1 AS (select  
    subq_0.c1 as c0, 
    case when (select ttt from students3)
           XOR
-- 1731282077
 case when (subq_0.c1 >
-- 777966854
 subq_0.c0) 
            or (null |
-- 857554980
 subq_0.c1) then (select ttt from students3)
             else (select ttt from students3)
             end
           then subq_0.c0 else subq_0.c0 end
       as c1
  from 
    (select  
          ref_1.student_id as c0, 
          ref_1.student_id2 as c1
        from 
          students as ref_1
        where ref_1.student_id2 &&
-- 1575003658
 case when (1=1) then null else null end
            ) as subq_0
  where coalesce(null,
      (select xxxxxxxx from students3)
        ) %
-- 1076209358
 case when (EXISTS (
          select  
              55 as c0, 
              subq_0.c1 as c1, 
              (select student_id2 from students)
                 as c2, 
              ref_2.student_id4 as c3, 
              (select student_id2 from students)
                 as c4, 
              subq_0.c1 as c5, 
              ref_2.student_id4 as c6, 
              92 as c7, 
              (select student_id2 from students)
                 as c8
            from 
              students3 as ref_2
            where ref_2.xxxxxxxx XOR
-- 2094520277
 ref_2.xxxxxxxx)) 
        or (case when (EXISTS (
                select  
                    26 as c0, 
                    ref_3.xxxxxxxx as c1, 
                    ref_3.xxxxxxxx as c2, 
                    subq_0.c0 as c3, 
                    subq_0.c0 as c4, 
                    (select ttt from students3)
                       as c5
                  from 
                    students3 as ref_3
                  where (48 is NULL) 
                    or (ref_3.ttt *
-- 1279130564
 null))) 
              and ((null >
-- 519572366
 subq_0.c1) 
                or ((select ttt from students3)
                     ^
-- 959881789
 null)) then (select ttt from students3)
               else (select ttt from students3)
               end
             =
-- 860868541
 (select xxxxxxxx from students3)
            ) then null else null end
      )
select  
    subq_1.c1 as c0
  from 
    (select  
          ref_5.student_id as c0, 
          ref_5.student_id as c1, 
          ref_5.student_id as c2
        from 
          students as ref_4
            left join students as ref_5
            on ((select ttt from students3)
                   ||
-- 450624808
 null)
        where (ref_4.student_id is NULL) 
          or ((EXISTS (
              select  
                  ref_5.student_id as c0, 
                  ref_6.c5 as c1, 
                  ref_6.c3 as c2, 
                  ref_4.student_id2 as c3, 
                  ref_6.c14 as c4, 
                  ref_5.student_id2 as c5, 
                  ref_6.c9 as c6, 
                  ref_4.student_id3 as c7
                from 
                  jennifer_0 as ref_6
                where ref_4.student_id2 %
-- 1019875926
 ref_6.c14)) 
            and (ref_4.student_id2 !=
-- 1580570024
 null))) as subq_1
  where (degrees
-- 821453180
(
        VALUES
-- 1866099888
(
          subq_1.c0)) >
-- 519572366
 subq_1.c1) 
    and (case when case when null |
-- 1065212892
 subq_1.c0 then (select ttt from students3)
               else (select ttt from students3)
               end
             <>
-- 190397991
 (select xxxxxxxx from students3)
             then subq_1.c2 else subq_1.c2 end
         OR
-- 150864827
 subq_1.c1)
