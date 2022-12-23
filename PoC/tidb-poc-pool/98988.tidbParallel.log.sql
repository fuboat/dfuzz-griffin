select  
  json_object
-- 1399311258
(
    subq_1.c0,
    case when (select ttt from students3)
           *
-- 2005525173
 null then (select ttt from students3)
         else (select ttt from students3)
         end
      ) as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_1.c0 as c3, 
  subq_1.c0 as c4, 
  subq_0.c0 as c5, 
  subq_1.c0 as c6
from 
  (select  
          ref_0.xxxxxxxx as c0
        from 
          students3 as ref_0
        where ref_0.ttt >=
-- 76912470
 ref_0.student_id4) as subq_0
    inner join (select  
          ref_4.student_id4 as c0
        from 
          students as ref_1
                left join students as ref_2
                on ((1=1))
              inner join students3 as ref_3
              on (ref_3.student_id4 >=
-- 95737916
 ref_2.student_id)
            left join students3 as ref_4
            on (ref_1.student_id3 &
-- 414930983
 ref_3.xxxxxxxx)
        where (EXISTS (
            select  
                ref_2.student_id as c0, 
                ref_4.student_id4 as c1, 
                ref_1.student_id as c2, 
                (select student_id from students)
                   as c3, 
                ref_2.student_id3 as c4
              from 
                students as ref_5
              where ((ref_4.xxxxxxxx *
-- 1589221326
 ref_4.ttt) 
                  or ((ref_5.student_id3 %
-- 1058371774
 ref_3.xxxxxxxx) 
                    or ((ref_4.xxxxxxxx |
-- 1051185046
 ref_4.xxxxxxxx) 
                      and (((1=1)) 
                        and (EXISTS (
                          select  
                              ref_6.student_id3 as c0, 
                              ref_2.student_id2 as c1, 
                              ref_6.student_id2 as c2, 
                              ref_4.xxxxxxxx as c3, 
                              ref_2.student_id as c4, 
                              29 as c5, 
                              (select student_id3 from students)
                                 as c6, 
                              ref_3.student_id4 as c7, 
                              ref_3.ttt as c8, 
                              ref_4.xxxxxxxx as c9, 
                              ref_2.student_id as c10
                            from 
                              students as ref_6
                            where EXISTS (
                              select  
                                  ref_3.ttt as c0, 
                                  ref_6.student_id3 as c1, 
                                  ref_6.student_id2 as c2, 
                                  ref_5.student_id3 as c3, 
                                  ref_6.student_id3 as c4, 
                                  ref_3.ttt as c5
                                from 
                                  students3 as ref_7
                                where ref_3.xxxxxxxx OR
-- 1443908254
 ref_4.xxxxxxxx))))))) 
                and (ref_2.student_id2 MOD
-- 142611409
 ref_3.xxxxxxxx))) 
          and (ref_2.student_id2 ||
-- 1755471652
 ref_3.student_id4)) as subq_1
    on (((1=1)) 
        and (subq_1.c0 !=
-- 373347640
 VALUES
-- 191860517
(
            subq_0.c0)))
where (null >=
-- 1556658347
 null) 
  or ((1=1))