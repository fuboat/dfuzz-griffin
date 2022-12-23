WITH 
jennifer_0 AS (select  
    case when (ref_0.student_id4 |
-- 2033505236
 ref_0.student_id4) 
        and (ref_0.ttt /
-- 653468858
 ref_0.xxxxxxxx) then ref_0.student_id4 else ref_0.student_id4 end
       as c0, 
    ref_0.ttt as c1
  from 
    students3 as ref_0
  where ref_0.xxxxxxxx OR
-- 1541027284
 case when ref_0.xxxxxxxx |
-- 1215828993
 ref_0.xxxxxxxx then ref_0.ttt else ref_0.ttt end
      )
select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_0.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    subq_0.c0 as c5
  from 
    (select  
            ref_1.xxxxxxxx as c0
          from 
            students3 as ref_1
          where ref_1.student_id4 is NULL) as subq_0
      right join (select  
            (select student_id4 from students3)
               as c0
          from 
            jennifer_0 as ref_2
              inner join students as ref_3
              on (((1=1)) 
                  or ((null OR
-- 959372260
 ref_3.student_id2) 
                    and ((((1=1)) 
                        and (((ref_3.student_id3 %
-- 149798315
 ref_2.c1) 
                            or (ref_3.student_id3 <
-- 722308542
 ref_2.c0)) 
                          or (ref_2.c0 is NULL))) 
                      or (((1<>1)) 
                        and (ref_3.student_id <
-- 722308542
 ref_2.c0)))))
          where (select ttt from students3)
               XOR
-- 471990783
 ref_2.c1) as subq_1
      on ((select ttt from students3)
             =
-- 1070575321
 null)
  where (subq_1.c0 AND
-- 677870460
 coalesce(VALUES
-- 395738724
(
          subq_1.c0),
        case when (subq_0.c0 <
-- 1450573622
 (select ttt from students3)
                ) 
            and (((subq_0.c0 *
-- 8936987
 subq_1.c0) 
                or ((1<>1))) 
              and (((select ttt from students3)
                     MOD
-- 410409117
 null) 
                and ((1=1)))) then null else null end
          )) 
    or (subq_1.c0 &
-- 1780695788
 null)
