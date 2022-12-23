WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    ref_2.student_id4 as c1, 
    54 as c2, 
    ref_4.xxxxxxxx as c3
  from 
    students as ref_0
        left join students3 as ref_1
          inner join students3 as ref_2
              left join students3 as ref_3
                left join students3 as ref_4
                on (ref_4.xxxxxxxx <=
-- 465654805
 ref_3.ttt)
              on ((select student_id4 from students3)
                     %
-- 89640750
 (select xxxxxxxx from students3)
                    )
            left join students as ref_5
            on (ref_4.ttt *
-- 805960462
 ref_5.student_id3)
          on (ref_1.ttt = ref_3.ttt )
        on (ref_1.student_id4 is NULL)
      inner join students as ref_6
          right join (select  
                ref_7.student_id4 as c0, 
                ref_7.xxxxxxxx as c1, 
                ref_7.student_id4 as c2
              from 
                students3 as ref_7
              where (1=1)) as subq_0
          on (ref_6.student_id3 = subq_0.c0 )
        inner join students as ref_8
        on (subq_0.c2 = ref_8.student_id )
      on (ref_4.ttt is not NULL)
  where (ref_5.student_id3 is NULL) 
    or (ref_0.student_id3 is NULL)), 

jennifer_1 AS (select  
    47 as c0
  from 
    (select  
          ref_11.student_id4 as c0
        from 
          students3 as ref_9
              inner join students3 as ref_10
              on (((ref_10.ttt ||
-- 137150484
 ref_10.ttt) 
                    and ((ref_9.xxxxxxxx is not NULL) 
                      or (ref_9.ttt ^
-- 1919285430
 ref_10.student_id4))) 
                  or (ref_9.xxxxxxxx is NULL))
            right join students3 as ref_11
            on (ref_10.xxxxxxxx >
-- 815021557
 ref_9.ttt)
        where ref_10.ttt <
-- 1973870590
 ref_9.xxxxxxxx) as subq_1
  where subq_1.c0 is not NULL), 

jennifer_2 AS (select  
    ref_16.student_id2 as c0, 
    ref_19.ttt as c1, 
    ref_15.student_id as c2, 
    ref_13.xxxxxxxx as c3
  from 
    students as ref_12
          left join students3 as ref_13
          on ((ref_13.student_id4 is NULL) 
              or (ref_13.xxxxxxxx MOD
-- 1891431366
 ref_13.xxxxxxxx))
        inner join students3 as ref_14
          inner join students as ref_15
            inner join students as ref_16
            on (null XOR
-- 1894414408
 null)
          on (ref_14.xxxxxxxx is NULL)
        on (ref_14.xxxxxxxx %
-- 1634051376
 ref_14.xxxxxxxx)
      right join (select  
              ref_18.student_id as c0, 
              (select ttt from students3)
                 as c1, 
              ref_18.student_id2 as c2, 
              ref_17.student_id3 as c3, 
              ref_17.student_id as c4, 
              ref_18.student_id as c5
            from 
              students as ref_17
                inner join students as ref_18
                on (ref_18.student_id MOD
-- 582599982
 (select xxxxxxxx from students3)
                      )
            where null &&
-- 643382209
 ref_18.student_id2) as subq_2
        inner join students3 as ref_19
          inner join (select  
                ref_20.student_id3 as c0, 
                7 as c1, 
                (select ttt from students3)
                   as c2, 
                ref_20.student_id as c3, 
                ref_20.student_id2 as c4, 
                ref_20.student_id as c5, 
                ref_20.student_id as c6, 
                ref_20.student_id3 as c7, 
                ref_20.student_id3 as c8, 
                ref_20.student_id3 as c9, 
                ref_20.student_id3 as c10, 
                ref_20.student_id as c11, 
                ref_20.student_id3 as c12
              from 
                students as ref_20
              where ((select student_id4 from students3)
                     *
-- 1011895705
 (select xxxxxxxx from students3)
                    ) 
                and (ref_20.student_id2 <>
-- 395213736
 ref_20.student_id)) as subq_3
          on ((subq_3.c0 <>
-- 2121222210
 null) 
              and ((((1<>1)) 
                  and ((select student_id3 from students)
                       is not NULL)) 
                and (subq_3.c3 is NULL)))
        on (((1=1)) 
            and ((1<>1)))
      on ((select xxxxxxxx from students3)
             ^
-- 603100422
 ref_13.xxxxxxxx)
  where ref_12.student_id3 <>
-- 395213736
 ref_19.student_id4), 

jennifer_3 AS (select  
    ref_25.xxxxxxxx as c0
  from 
    (select  
            ref_21.student_id4 as c0, 
            ref_22.student_id2 as c1, 
            ref_22.student_id2 as c2, 
            ref_24.ttt as c3, 
            ref_24.ttt as c4, 
            ref_21.ttt as c5, 
            (select student_id3 from students)
               as c6, 
            ref_21.ttt as c7
          from 
            students3 as ref_21
                left join students as ref_22
                  right join students3 as ref_23
                  on ((1<>1))
                on (ref_22.student_id3 ^
-- 1816649024
 ref_22.student_id)
              inner join students3 as ref_24
              on (ref_21.ttt ||
-- 137150484
 ref_24.ttt)
          where ref_24.ttt <=
-- 1593005632
 ref_23.ttt) as subq_4
      left join students3 as ref_25
          inner join students3 as ref_26
          on ((1=1))
        inner join students as ref_27
          right join students as ref_28
          on ((ref_27.student_id is not NULL) 
              or (EXISTS (
                select  
                    (select student_id2 from students)
                       as c0, 
                    ref_29.ttt as c1, 
                    ref_28.student_id2 as c2
                  from 
                    students3 as ref_29
                  where ref_29.ttt <=
-- 1351554236
 ref_29.xxxxxxxx)))
        on (null OR
-- 412097364
 ref_26.xxxxxxxx)
      on (ref_26.xxxxxxxx MOD
-- 150864827
 ref_26.ttt)
  where (ref_28.student_id is not NULL) 
    or (VALUES
-- 1972166348
(
        subq_4.c5) MOD
-- 2001625606
 ref_25.xxxxxxxx))
select  
    case when (select student_id from students)
           <
-- 760430804
 case when (select student_id4 from students3)
               XOR
-- 23194568
 subq_5.c4 then subq_5.c3 else subq_5.c3 end
           then round
-- 1360371298
(
        subq_5.c2) else round
-- 1360371298
(
        subq_5.c2) end
       as c0, 
    ascii
-- 882500629
(
      nullif(null,
        case when (select ttt from students3)
               |
-- 350285732
 subq_5.c3 then (select ttt from students3)
             else (select ttt from students3)
             end
          )) as c1, 
    subq_5.c2 as c2, 
    subq_5.c2 as c3, 
    subq_5.c2 as c4, 
    subq_5.c2 as c5
  from 
    (select  
          ref_33.c0 as c0, 
          ref_32.c0 as c1, 
          ref_32.c0 as c2, 
          case when EXISTS (
              select  
                  ref_34.c0 as c0
                from 
                  jennifer_1 as ref_34
                where (1<>1)) then ref_31.c3 else ref_31.c3 end
             as c3, 
          ref_32.c0 as c4
        from 
          jennifer_1 as ref_30
              inner join jennifer_0 as ref_31
              on (31 =
-- 1068812584
 ref_30.c0)
            left join jennifer_1 as ref_32
              left join jennifer_3 as ref_33
              on (ref_33.c0 <=
-- 1167059054
 ref_33.c0)
            on (ref_31.c2 = ref_32.c0 )
        where (ref_31.c0 is NULL) 
          or (null XOR
-- 2136142742
 ref_32.c0)) as subq_5
  where case when (subq_5.c1 is not NULL) 
        or ((null |
-- 198713221
 subq_5.c1) 
          and ((select ttt from students3)
               >=
-- 1477211859
 (select ttt from students3)
              )) then nullif((select ttt from students3)
          ,
        (select ttt from students3)
          ) else nullif((select ttt from students3)
          ,
        (select ttt from students3)
          ) end
       &
-- 1256850202
 null
