select  
  ref_8.student_id4 as c0, 
  ref_4.student_id4 as c1, 
  ref_9.xxxxxxxx as c2, 
  ref_8.ttt as c3
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_0.student_id4 as c1, 
            ref_1.student_id2 as c2, 
            ref_2.student_id2 as c3, 
            ref_1.student_id2 as c4, 
            ref_1.student_id2 as c5, 
            ref_1.student_id3 as c6, 
            ref_1.student_id as c7, 
            ref_1.student_id as c8, 
            ref_0.xxxxxxxx as c9, 
            ref_0.xxxxxxxx as c10, 
            ref_1.student_id as c11, 
            ref_1.student_id3 as c12, 
            ref_2.student_id as c13, 
            ref_1.student_id as c14
          from 
            students3 as ref_0
                right join students as ref_1
                on (ref_0.xxxxxxxx AND
-- 960138706
 ref_1.student_id3)
              right join students as ref_2
              on ((1=1))
          where (select xxxxxxxx from students3)
               ||
-- 1828269806
 ref_0.xxxxxxxx) as subq_0
      inner join students3 as ref_3
      on (subq_0.c13 = ref_3.student_id4 )
    left join students3 as ref_4
        inner join students3 as ref_5
          left join students3 as ref_6
              right join students as ref_7
              on ((1<>1))
            left join students3 as ref_8
                inner join students3 as ref_9
                on ((ref_8.xxxxxxxx /
-- 73090285
 ref_8.ttt) 
                    or (ref_9.xxxxxxxx AND
-- 1533610275
 ref_8.xxxxxxxx))
              right join students as ref_10
              on (ref_8.student_id4 = ref_10.student_id )
            on ((1<>1))
          on (ref_5.student_id4 ||
-- 408752484
 ref_5.xxxxxxxx)
        on (null OR
-- 1234806168
 ref_8.xxxxxxxx)
      inner join students3 as ref_11
        inner join students as ref_12
        on ((1<>1))
      on (ref_9.xxxxxxxx <=
-- 750325646
 ref_8.xxxxxxxx)
    on (ref_12.student_id3 is NULL)
where JSON_QUOTE
-- 1633640703
(
    COALESCE
-- 1969273663
(
      case when ref_9.ttt &
-- 232777707
 subq_0.c9 then ref_6.xxxxxxxx else ref_6.xxxxxxxx end
        ,
      ref_6.xxxxxxxx)) %
-- 1242176346
 nullif(ref_3.ttt,
    ref_3.ttt)