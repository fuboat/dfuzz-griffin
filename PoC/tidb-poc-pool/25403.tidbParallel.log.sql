select  
  case when null LIKE
-- 712838100
 subq_1.c6 then subq_1.c7 else subq_1.c7 end
     as c0, 
  subq_1.c2 as c1, 
  json_object
-- 510837867
(
    case when ceiling
-- 895876606
(
          case when (select ttt from students3)
                 <
-- 1980263431
 (select ttt from students3)
                 then (select ttt from students3)
               else (select ttt from students3)
               end
            ) <=
-- 1016835481
 subq_1.c4 then case when subq_1.c0 is NULL then null else null end
         else case when subq_1.c0 is NULL then null else null end
         end
      ,
    subq_1.c6) as c2
from 
  (select  
        nullif(subq_0.c9,
          subq_0.c2) as c0, 
        subq_0.c20 as c1, 
        (select xxxxxxxx from students3)
           as c2, 
        subq_0.c5 as c3, 
        subq_0.c19 as c4, 
        subq_0.c13 as c5, 
        subq_0.c15 as c6, 
        subq_0.c18 as c7, 
        subq_0.c14 as c8
      from 
        (select  
              ref_2.student_id2 as c0, 
              ref_1.student_id4 as c1, 
              ref_0.student_id2 as c2, 
              ref_3.student_id3 as c3, 
              ref_0.student_id2 as c4, 
              (select xxxxxxxx from students3)
                 as c5, 
              ref_0.student_id3 as c6, 
              ref_2.student_id3 as c7, 
              ref_3.student_id as c8, 
              ref_0.student_id2 as c9, 
              ref_0.student_id2 as c10, 
              ref_0.student_id as c11, 
              ref_3.student_id as c12, 
              ref_2.student_id as c13, 
              ref_3.student_id as c14, 
              (select student_id3 from students)
                 as c15, 
              ref_2.student_id2 as c16, 
              ref_3.student_id3 as c17, 
              ref_1.xxxxxxxx as c18, 
              (select student_id from students)
                 as c19, 
              ref_2.student_id3 as c20
            from 
              students as ref_0
                  right join students3 as ref_1
                  on (ref_1.ttt LIKE
-- 1034941247
 ref_1.ttt)
                left join students as ref_2
                  left join students as ref_3
                  on (ref_2.student_id2 <=
-- 1387508863
 (select ttt from students3)
                        )
                on (ref_1.xxxxxxxx ^
-- 283104774
 ref_1.student_id4)
            where (1=1)) as subq_0
      where (VALUES
-- 1294867516
(
            subq_0.c5) MOD
-- 1435014241
 (select ttt from students3)
            ) 
        or (subq_0.c12 AND
-- 1066926180
 subq_0.c5)) as subq_1
where case when EXISTS (
      select  
          ref_10.student_id2 as c0, 
          subq_1.c5 as c1, 
          (select xxxxxxxx from students3)
             as c2
        from 
          students as ref_5
                right join students3 as ref_6
                on (ref_5.student_id = ref_6.student_id4 )
              right join students3 as ref_7
              on ((1<>1))
            inner join students as ref_8
              inner join students as ref_9
                  inner join students as ref_10
                  on (ref_10.student_id is NULL)
                inner join students3 as ref_11
                on ((ref_11.ttt ||
-- 1580316073
 ref_11.ttt) 
                    or ((1=1)))
              on (ref_8.student_id = ref_10.student_id )
            on (subq_1.c5 >
-- 2088606287
 subq_1.c4)
        where ref_11.ttt is not NULL) then case when subq_1.c2 !=
-- 983913488
 subq_1.c7 then (select ttt from students3)
         else (select ttt from students3)
         end
       else case when subq_1.c2 !=
-- 983913488
 subq_1.c7 then (select ttt from students3)
         else (select ttt from students3)
         end
       end
     *
-- 583752421
 subq_1.c3