select  
  case when ref_7.ttt <
-- 1311907651
 ref_7.ttt then ref_9.student_id2 else ref_9.student_id2 end
     as c0, 
  ref_11.student_id as c1, 
  ref_9.student_id2 as c2, 
  ADDTIME
-- 1139955152
(
    JSON_REMOVE
-- 2124056792
(
      subq_1.c8,
      subq_1.c11),
    subq_1.c5) as c3, 
  ref_4.xxxxxxxx as c4, 
  case when ref_4.xxxxxxxx ^
-- 1753492792
 subq_2.c2 then 59 else 59 end
     as c5
from 
  (select  
          ref_1.student_id4 as c0
        from 
          students as ref_0
            right join students3 as ref_1
            on (ref_1.student_id4 <
-- 2140634059
 ref_0.student_id2)
        where VALUES
-- 1384525171
(
            ref_1.ttt) =
-- 2001621158
 case when ref_0.student_id2 is not NULL then ref_0.student_id2 else ref_0.student_id2 end
            ) as subq_0
    inner join (select distinct 
            ref_2.student_id3 as c0, 
            ref_2.student_id as c1, 
            82 as c2, 
            ref_2.student_id as c3, 
            ref_2.student_id3 as c4, 
            ref_2.student_id3 as c5, 
            ref_2.student_id as c6, 
            ref_2.student_id2 as c7, 
            ref_2.student_id3 as c8, 
            96 as c9, 
            ref_2.student_id2 as c10, 
            ref_2.student_id as c11, 
            ref_2.student_id3 as c12
          from 
            students as ref_2
          where (select ttt from students3)
               OR
-- 369949465
 null) as subq_1
      right join (select  
              ref_3.student_id2 as c0, 
              ref_3.student_id3 as c1, 
              (select ttt from students3)
                 as c2, 
              ref_3.student_id3 as c3, 
              ref_3.student_id2 as c4, 
              ref_3.student_id3 as c5, 
              ref_3.student_id as c6, 
              ref_3.student_id2 as c7
            from 
              students as ref_3
            where (select xxxxxxxx from students3)
                 ||
-- 1734750190
 null) as subq_2
        left join students3 as ref_4
            inner join students3 as ref_5
              right join students as ref_6
              on (ref_5.student_id4 !=
-- 92295431
 ref_5.xxxxxxxx)
            on (ref_4.xxxxxxxx ^
-- 1084258597
 ref_6.student_id)
          inner join students3 as ref_7
            inner join students as ref_8
                inner join students as ref_9
                on (((select xxxxxxxx from students3)
                         =
-- 951958779
 (select xxxxxxxx from students3)
                        ) 
                    and ((null LIKE
-- 2012444768
 ref_9.student_id3) 
                      and ((EXISTS (
                          select  
                              ref_9.student_id3 as c0, 
                              ref_10.student_id as c1, 
                              ref_10.student_id3 as c2
                            from 
                              students as ref_10
                            where (select xxxxxxxx from students3)
                                 LIKE
-- 749856158
 null)) 
                        or (ref_9.student_id3 OR
-- 483911450
 (select ttt from students3)
                            ))))
              right join students as ref_11
              on ((select xxxxxxxx from students3)
                     XOR
-- 1215817075
 (select ttt from students3)
                    )
            on (((1<>1)) 
                or (((1=1)) 
                  or (ref_9.student_id3 XOR
-- 1533422750
 ref_7.ttt)))
          on ((ref_7.xxxxxxxx is not NULL) 
              or ((ref_9.student_id3 >
-- 1513785815
 ref_4.xxxxxxxx) 
                and ((1=1))))
        on (subq_2.c7 = ref_4.student_id4 )
      on ((subq_1.c2 is NULL) 
          and (ref_5.ttt >
-- 1945973061
 subq_2.c7))
    on ((ref_11.student_id2 is NULL) 
        or (ref_11.student_id2 *
-- 1373487512
 null))
where EXISTS (
  select  
      case when subq_1.c8 MOD
-- 1187284596
 ref_4.xxxxxxxx then subq_2.c5 else subq_2.c5 end
         as c0, 
      subq_0.c0 as c1, 
      ref_8.student_id3 as c2
    from 
      students as ref_12
    where subq_2.c4 is not NULL)