select  
  ref_9.student_id as c0, 
  ref_7.student_id as c1
from 
  (select  
          7 as c0, 
          ref_1.student_id as c1, 
          ref_1.student_id3 as c2
        from 
          students as ref_0
            inner join students as ref_1
            on (ref_1.student_id3 !=
-- 1969044901
 (select ttt from students3)
                  )
        where ref_0.student_id2 is not NULL) as subq_0
    left join students3 as ref_2
              inner join students as ref_3
              on (ref_2.student_id4 = ref_3.student_id )
            inner join students as ref_4
                right join students as ref_5
                on ((ref_4.student_id3 |
-- 1117667944
 (select ttt from students3)
                        ) 
                    or (ref_5.student_id3 is not NULL))
              inner join students as ref_6
                inner join students as ref_7
                on (ref_6.student_id = ref_7.student_id )
              on (ref_5.student_id3 is not NULL)
            on (ref_5.student_id2 %
-- 2008572202
 ref_4.student_id3)
          inner join students3 as ref_8
            inner join students as ref_9
                left join students as ref_10
                on ((select ttt from students3)
                       |
-- 1942973942
 (select xxxxxxxx from students3)
                      )
              inner join students as ref_11
              on (ref_10.student_id2 is NULL)
            on (ref_10.student_id3 LIKE
-- 330588736
 ref_8.xxxxxxxx)
          on (ref_3.student_id3 = ref_10.student_id )
        left join (select  
              ref_12.xxxxxxxx as c0, 
              ref_12.xxxxxxxx as c1, 
              ref_12.ttt as c2, 
              ref_12.student_id4 as c3, 
              ref_12.ttt as c4
            from 
              students3 as ref_12
            where (ref_12.ttt %
-- 388568830
 ref_12.student_id4) 
              and ((1=1))) as subq_1
        on (ref_8.xxxxxxxx ||
-- 557878660
 ref_3.student_id)
      inner join students3 as ref_13
      on (ref_2.xxxxxxxx >=
-- 370751884
 ref_13.ttt)
    on (ref_2.ttt is NULL)
where POWER
-- 433039960
(
    ref_5.student_id2,
    VALUES
-- 86354754
(
      ref_4.student_id3)) OR
-- 815859315
 ref_10.student_id