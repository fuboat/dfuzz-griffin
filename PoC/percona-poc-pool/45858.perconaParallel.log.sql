select  
  case when (select ttt from students3)
         >
-- 1101100781
 coalesce((select xxxxxxxx from students3)
          ,
        (select xxxxxxxx from students3)
          ) then subq_1.c0 else subq_1.c0 end
     as c0, 
  subq_1.c8 as c1
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c1 as c1, 
        subq_0.c1 as c2, 
        case when ((subq_0.c1 >
-- 311450225
 null) 
              or (null !=
-- 1966459316
 (select xxxxxxxx from students3)
                  )) 
            and (subq_0.c0 |
-- 2117349927
 (select ttt from students3)
                ) then subq_0.c1 else subq_0.c1 end
           as c3, 
        coalesce(subq_0.c0,
          subq_0.c1) as c4, 
        subq_0.c1 as c5, 
        7 as c6, 
        case when EXISTS (
            select  
                ref_3.student_id as c0, 
                68 as c1, 
                subq_0.c0 as c2, 
                subq_0.c1 as c3
              from 
                students as ref_3
              where null LIKE
-- 725411543
 (select ttt from students3)
                  ) then case when EXISTS (
              select  
                  ref_4.student_id2 as c0, 
                  subq_0.c0 as c1, 
                  subq_0.c0 as c2, 
                  subq_0.c0 as c3, 
                  subq_0.c0 as c4, 
                  ref_4.student_id as c5, 
                  ref_4.student_id3 as c6, 
                  ref_4.student_id3 as c7, 
                  subq_0.c0 as c8, 
                  subq_0.c0 as c9, 
                  ref_4.student_id2 as c10
                from 
                  students as ref_4
                where null =
-- 1986508518
 (select ttt from students3)
                    ) then 70 else 70 end
             else case when EXISTS (
              select  
                  ref_4.student_id2 as c0, 
                  subq_0.c0 as c1, 
                  subq_0.c0 as c2, 
                  subq_0.c0 as c3, 
                  subq_0.c0 as c4, 
                  ref_4.student_id as c5, 
                  ref_4.student_id3 as c6, 
                  ref_4.student_id3 as c7, 
                  subq_0.c0 as c8, 
                  subq_0.c0 as c9, 
                  ref_4.student_id2 as c10
                from 
                  students as ref_4
                where null =
-- 1986508518
 (select ttt from students3)
                    ) then 70 else 70 end
             end
           as c7, 
        subq_0.c0 as c8, 
        subq_0.c1 as c9, 
        subq_0.c0 as c10, 
        subq_0.c1 as c11
      from 
        (select  
              (select student_id4 from students3)
                 as c0, 
              (select student_id3 from students)
                 as c1
            from 
              students as ref_0
                inner join students as ref_1
                on (null LIKE
-- 725411543
 (select ttt from students3)
                      )
            where ((ref_1.student_id is not NULL) 
                and ((1<>1))) 
              and (EXISTS (
                select  
                    ref_2.student_id4 as c0, 
                    ref_1.student_id as c1, 
                    ref_1.student_id3 as c2, 
                    ref_1.student_id as c3, 
                    (select ttt from students3)
                       as c4, 
                    ref_2.ttt as c5, 
                    ref_1.student_id3 as c6, 
                    ref_1.student_id2 as c7, 
                    ref_1.student_id2 as c8, 
                    ref_0.student_id2 as c9, 
                    (select student_id from students)
                       as c10, 
                    ref_2.xxxxxxxx as c11, 
                    ref_1.student_id2 as c12, 
                    ref_2.student_id4 as c13, 
                    ref_2.ttt as c14
                  from 
                    students3 as ref_2
                  where ref_2.student_id4 <>
-- 1820782794
 ref_0.student_id2))) as subq_0
      where (select ttt from students3)
           &&
-- 1960919826
 null) as subq_1
where null &&
-- 1469324930
 coalesce(case when (null XOR
-- 161354207
 (select xxxxxxxx from students3)
            ) 
        and ((select xxxxxxxx from students3)
             =
-- 1986508518
 st_polygonfromwkb
-- 895799215
(
            subq_1.c2)) then coalesce((select xxxxxxxx from students3)
          ,
        case when ((null XOR
-- 2075846165
 66) 
              and (subq_1.c1 %
-- 1412100216
 subq_1.c9)) 
            or ((select ttt from students3)
                 ||
-- 1433415648
 subq_1.c5) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ) else coalesce((select xxxxxxxx from students3)
          ,
        case when ((null XOR
-- 2075846165
 66) 
              and (subq_1.c1 %
-- 1412100216
 subq_1.c9)) 
            or ((select ttt from students3)
                 ||
-- 1433415648
 subq_1.c5) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ) end
      ,
    coalesce(ST_Intersection
-- 78935599
(
        (select ttt from students3)
          ,
        (select xxxxxxxx from students3)
          ),
      st_crosses
-- 472111873
(
        null,
        81)))