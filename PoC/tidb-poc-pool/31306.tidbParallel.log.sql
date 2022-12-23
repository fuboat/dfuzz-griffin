select  
  case when ref_0.ttt &
-- 1639672320
 ref_1.student_id3 then ref_2.student_id3 else ref_2.student_id3 end
     as c0, 
  ref_1.student_id2 as c1, 
  18 as c2, 
  ref_0.xxxxxxxx as c3, 
  ref_5.student_id3 as c4, 
  case when (select ttt from students3)
         >
-- 2140735740
 ref_0.xxxxxxxx then ref_2.student_id2 else ref_2.student_id2 end
     as c5, 
  ref_7.student_id3 as c6, 
  ref_0.student_id4 as c7, 
  subq_1.c9 as c8, 
  ref_6.student_id4 as c9, 
  subq_0.c3 as c10, 
  ref_0.ttt as c11
from 
  students3 as ref_0
        inner join students as ref_1
          inner join students as ref_2
          on (ref_1.student_id2 = ref_2.student_id )
        on ((19 is not NULL) 
            and ((((((1=1)) 
                    and (ref_0.ttt |
-- 232970514
 ref_0.ttt)) 
                  and (((1=1)) 
                    and (ref_0.xxxxxxxx OR
-- 1146162141
 null))) 
                or (ref_0.xxxxxxxx &&
-- 1385006734
 (select ttt from students3)
                    )) 
              or ((1=1))))
      inner join (select  
            ref_3.student_id3 as c0, 
            ref_3.student_id2 as c1, 
            ref_4.student_id3 as c2, 
            ref_4.student_id3 as c3
          from 
            students as ref_3
              inner join students as ref_4
              on (null &
-- 1939309556
 (select xxxxxxxx from students3)
                    )
          where null LIKE
-- 268323726
 (select ttt from students3)
              ) as subq_0
      on (ref_1.student_id2 = subq_0.c0 )
    right join students as ref_5
        left join students3 as ref_6
          inner join students as ref_7
          on (ref_7.student_id is NULL)
        on ((1=1))
      inner join (select  
            ref_8.xxxxxxxx as c0, 
            70 as c1, 
            (select xxxxxxxx from students3)
               as c2, 
            ref_8.xxxxxxxx as c3, 
            ref_8.ttt as c4, 
            29 as c5, 
            ref_8.xxxxxxxx as c6, 
            ref_8.student_id4 as c7, 
            69 as c8, 
            ref_8.ttt as c9
          from 
            students3 as ref_8
          where ((ref_8.ttt is NULL) 
              and ((62 &
-- 1199709539
 (select ttt from students3)
                    ) 
                and (ref_8.xxxxxxxx OR
-- 1368676368
 ref_8.xxxxxxxx))) 
            and ((EXISTS (
                select  
                    ref_8.xxxxxxxx as c0, 
                    94 as c1, 
                    ref_9.student_id as c2, 
                    ref_9.student_id3 as c3
                  from 
                    students as ref_9
                  where EXISTS (
                    select  
                        ref_10.student_id as c0, 
                        ref_9.student_id3 as c1, 
                        ref_10.student_id2 as c2, 
                        ref_9.student_id3 as c3, 
                        ref_8.xxxxxxxx as c4, 
                        (select student_id3 from students)
                           as c5
                      from 
                        students as ref_10
                      where EXISTS (
                        select  
                            ref_10.student_id3 as c0, 
                            ref_10.student_id2 as c1, 
                            ref_10.student_id2 as c2, 
                            ref_9.student_id as c3, 
                            ref_11.student_id3 as c4
                          from 
                            students as ref_11
                          where ref_9.student_id MOD
-- 842217685
 ref_8.ttt)))) 
              or (ref_8.student_id4 ^
-- 1722900352
 98))) as subq_1
      on (subq_1.c0 /
-- 1952822940
 subq_1.c3)
    on (subq_1.c8 %
-- 299872531
 ref_6.xxxxxxxx)
where VALUES
-- 1077277188
(
    ref_6.xxxxxxxx) *
-- 1582856128
 ref_0.student_id4