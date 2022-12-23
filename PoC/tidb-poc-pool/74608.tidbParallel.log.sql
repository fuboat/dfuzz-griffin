select  
  case when (select ttt from students3)
         !=
-- 223308246
 subq_1.c4 then case when ((subq_1.c1 %
-- 1539519354
 subq_1.c1) 
          and (subq_1.c1 <=
-- 1993429385
 subq_1.c3)) 
        and (12 %
-- 2065051334
 subq_1.c11) then subq_1.c11 else subq_1.c11 end
       else case when ((subq_1.c1 %
-- 1539519354
 subq_1.c1) 
          and (subq_1.c1 <=
-- 1993429385
 subq_1.c3)) 
        and (12 %
-- 2065051334
 subq_1.c11) then subq_1.c11 else subq_1.c11 end
       end
     as c0, 
  subq_1.c4 as c1, 
  60 as c2, 
  JSON_MERGE_PATCH
-- 1719171765
(
    subq_1.c0,
    subq_1.c1) as c3
from 
  (select  
        ref_2.student_id2 as c0, 
        case when ref_3.xxxxxxxx *
-- 1349247299
 ref_3.ttt then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
           as c1, 
        11 as c2, 
        ref_2.student_id as c3, 
        case when subq_0.c4 <>
-- 932021116
 ref_3.xxxxxxxx then 60 else 60 end
           as c4, 
        ref_2.student_id2 as c5, 
        ref_4.student_id3 as c6, 
        22 as c7, 
        ref_2.student_id2 as c8, 
        ref_2.student_id3 as c9, 
        ref_2.student_id3 as c10, 
        VALUES
-- 313093321
(
          ref_5.student_id3) as c11, 
        ref_4.student_id2 as c12, 
        ref_2.student_id3 as c13, 
        case when ref_1.student_id &
-- 888959006
 ref_3.xxxxxxxx then ref_5.student_id else ref_5.student_id end
           as c14, 
        ref_1.student_id3 as c15
      from 
        (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id as c1, 
                ref_0.student_id2 as c2, 
                ref_0.student_id as c3, 
                (select student_id2 from students)
                   as c4
              from 
                students as ref_0
              where (ref_0.student_id2 !=
-- 676662454
 ref_0.student_id3) 
                or ((ref_0.student_id is NULL) 
                  or (ref_0.student_id is not NULL))) as subq_0
          inner join students as ref_1
              inner join students as ref_2
                inner join students3 as ref_3
                on (ref_2.student_id = ref_3.student_id4 )
              on (ref_3.xxxxxxxx &
-- 2053532090
 ref_3.ttt)
            left join students as ref_4
              right join students as ref_5
              on ((select ttt from students3)
                     =
-- 778451002
 null)
            on (ref_2.student_id2 = ref_4.student_id )
          on (ref_1.student_id2 &&
-- 1198024801
 ref_3.ttt)
      where (ref_3.xxxxxxxx >
-- 210233664
 ref_3.ttt) 
        and (EXISTS (
          select  
              75 as c0, 
              ref_2.student_id as c1, 
              ref_4.student_id as c2, 
              ref_5.student_id3 as c3
            from 
              students as ref_6
            where EXISTS (
              select  
                  ref_7.student_id as c0, 
                  (select student_id3 from students)
                     as c1, 
                  ref_4.student_id as c2, 
                  ref_4.student_id as c3, 
                  ref_2.student_id as c4, 
                  ref_1.student_id2 as c5, 
                  ref_5.student_id as c6, 
                  ref_3.xxxxxxxx as c7, 
                  ref_2.student_id3 as c8, 
                  ref_1.student_id2 as c9
                from 
                  students as ref_7
                where ref_3.ttt ||
-- 1477774827
 ref_3.xxxxxxxx)))) as subq_1
where ((74 ^
-- 254355975
 subq_1.c11) 
    and ((subq_1.c6 <>
-- 519572366
 subq_1.c11) 
      or (nullif((select xxxxxxxx from students3)
            ,
          subq_1.c1) OR
-- 351897293
 4))) 
  and (subq_1.c1 ||
-- 1088709635
 subq_1.c0)