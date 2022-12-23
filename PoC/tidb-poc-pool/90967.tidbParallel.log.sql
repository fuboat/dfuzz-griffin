WITH 
jennifer_0 AS (select  
    subq_1.c1 as c0, 
    81 as c1, 
    subq_1.c0 as c2, 
    subq_1.c1 as c3, 
    subq_1.c0 as c4, 
    subq_1.c2 as c5, 
    JSON_REMOVE
-- 101255940
(
      null,
      case when subq_1.c1 AND
-- 1473903916
 (select ttt from students3)
             then null else null end
        ) as c6, 
    subq_1.c3 as c7, 
    subq_1.c1 as c8, 
    31 as c9, 
    subq_1.c0 as c10, 
    subq_1.c1 as c11, 
    subq_1.c0 as c12, 
    nullif(subq_1.c2,
      subq_1.c0) as c13, 
    case when (1=1) then subq_1.c2 else subq_1.c2 end
       as c14, 
    case when (1<>1) then subq_1.c0 else subq_1.c0 end
       as c15, 
    subq_1.c1 as c16, 
    case when (coalesce(null,
            null) ^
-- 1974690044
 subq_1.c0) 
        and ((null ^
-- 1925488417
 (select xxxxxxxx from students3)
              ) 
          or ((select student_id4 from students3)
               *
-- 1217906454
 null)) then subq_1.c1 else subq_1.c1 end
       as c17, 
    (select student_id4 from students3)
       as c18, 
    subq_1.c0 as c19, 
    subq_1.c1 as c20, 
    subq_1.c2 as c21, 
    subq_1.c2 as c22
  from 
    (select  
          subq_0.c0 as c0, 
          subq_0.c0 as c1, 
          subq_0.c1 as c2, 
          45 as c3
        from 
          (select  
                ref_0.student_id3 as c0, 
                55 as c1
              from 
                students as ref_0
              where (select ttt from students3)
                   MOD
-- 1179695789
 (select ttt from students3)
                  ) as subq_0
        where null /
-- 1566589325
 subq_0.c1) as subq_1
  where (subq_1.c3 is not NULL) 
    or (case when subq_1.c3 is not NULL then null else null end
         XOR
-- 43197412
 (select xxxxxxxx from students3)
        )), 

jennifer_1 AS (select  
    subq_2.c5 as c0, 
    subq_2.c4 as c1, 
    subq_2.c2 as c2
  from 
    (select  
          ref_2.xxxxxxxx as c0, 
          ref_1.student_id as c1, 
          ref_1.student_id as c2, 
          ref_1.student_id2 as c3, 
          ref_1.student_id2 as c4, 
          ref_2.xxxxxxxx as c5
        from 
          students as ref_1
            inner join students3 as ref_2
            on (ref_1.student_id3 = ref_2.student_id4 )
        where ref_2.xxxxxxxx =
-- 1533500750
 ref_1.student_id3) as subq_2
  where (1<>1)), 

jennifer_2 AS (select  
    ref_4.xxxxxxxx as c0
  from 
    students3 as ref_3
      inner join students3 as ref_4
        inner join students3 as ref_5
        on (ref_4.student_id4 = ref_5.student_id4 )
      on (ref_4.student_id4 is NULL)
  where ref_3.student_id4 ^
-- 1130977433
 ref_3.ttt), 

jennifer_3 AS (select  
    ref_6.xxxxxxxx as c0, 
    coalesce(ref_6.ttt,
      ref_6.ttt) as c1
  from 
    students3 as ref_6
  where (1=1)), 

jennifer_4 AS (select  
    AES_DECRYPT
-- 1506718838
(
      coalesce((select ttt from students3)
          ,
        case when (subq_3.c1 is not NULL) 
            and (subq_3.c0 is NULL) then (select ttt from students3)
             else (select ttt from students3)
             end
          ),
      subq_3.c0) as c0, 
    subq_3.c1 as c1
  from 
    (select  
          58 as c0, 
          ref_7.student_id2 as c1, 
          ref_7.student_id2 as c2
        from 
          students as ref_7
        where ((select ttt from students3)
               OR
-- 386080107
 (select ttt from students3)
              ) 
          or ((select ttt from students3)
               MOD
-- 97058815
 ref_7.student_id2)) as subq_3
  where ((subq_3.c1 is not NULL) 
      and (subq_3.c0 is not NULL)) 
    or ((subq_3.c2 <
-- 1483200960
 subq_3.c2) 
      and (case when null <=
-- 1522624960
 subq_3.c0 then (select ttt from students3)
             else (select ttt from students3)
             end
           |
-- 2128411393
 subq_3.c0))), 

jennifer_5 AS (select  
    ref_10.student_id3 as c0, 
    ref_8.student_id3 as c1
  from 
    students as ref_8
        inner join students3 as ref_9
            inner join students as ref_10
            on (ref_9.student_id4 = ref_10.student_id )
          left join students3 as ref_11
          on (ref_11.xxxxxxxx %
-- 690403859
 ref_9.ttt)
        on ((select ttt from students3)
               ^
-- 888093974
 ref_8.student_id2)
      left join students3 as ref_12
      on (ref_9.student_id4 /
-- 1818137595
 ref_11.student_id4)
  where ref_8.student_id =
-- 1839218782
 ref_9.student_id4), 

jennifer_6 AS (select  
    ref_13.xxxxxxxx as c0
  from 
    students3 as ref_13
  where EXISTS (
    select  
        ref_18.student_id3 as c0, 
        ref_13.ttt as c1, 
        ref_15.student_id2 as c2
      from 
        students as ref_14
              inner join students as ref_15
                inner join students as ref_16
                  inner join students3 as ref_17
                  on ((((ref_13.xxxxxxxx <
-- 1571049917
 ref_16.student_id) 
                          or ((ref_13.ttt ^
-- 853015096
 ref_17.ttt) 
                            or ((ref_13.xxxxxxxx LIKE
-- 202314462
 ref_13.xxxxxxxx) 
                              or (ref_16.student_id2 ^
-- 1969805386
 ref_16.student_id3)))) 
                        and ((1=1))) 
                      and (ref_17.xxxxxxxx /
-- 1361589224
 ref_13.ttt))
                on ((ref_15.student_id3 AND
-- 1265966581
 (select xxxxxxxx from students3)
                        ) 
                    or (ref_13.ttt !=
-- 1338231867
 ref_15.student_id3))
              on (ref_14.student_id3 = ref_17.student_id4 )
            inner join students as ref_18
            on (ref_13.student_id4 /
-- 1818137595
 ref_14.student_id)
          inner join students3 as ref_19
          on (ref_14.student_id3 &
-- 1603237856
 ref_13.xxxxxxxx)
      where ref_13.xxxxxxxx |
-- 384532623
 ref_17.ttt))
select  
    case when ref_33.c5 !=
-- 48383758
 (select xxxxxxxx from students3)
           then ref_30.c0 else ref_30.c0 end
       as c0, 
    ref_27.c0 as c1, 
    ref_29.c0 as c2, 
    ref_29.c0 as c3, 
    ref_23.xxxxxxxx as c4, 
    30 as c5, 
    ref_22.c1 as c6, 
    (select student_id2 from students)
       as c7, 
    ref_32.xxxxxxxx as c8, 
    ref_27.c0 as c9, 
    case when ref_28.ttt is NULL then ref_24.c0 else ref_24.c0 end
       as c10, 
    ref_23.student_id4 as c11, 
    case when (select xxxxxxxx from students3)
           %
-- 222285664
 ref_24.c0 then 94 else 94 end
       as c12, 
    ref_26.c0 as c13, 
    36 as c14, 
    subq_4.c4 as c15, 
    ref_28.student_id4 as c16, 
    ref_32.student_id4 as c17, 
    23 as c18, 
    ref_23.xxxxxxxx as c19, 
    ref_29.c1 as c20, 
    ref_26.c0 as c21, 
    subq_4.c4 as c22
  from 
    (select  
              ref_21.c2 as c0, 
              (select student_id from students)
                 as c1, 
              ref_20.xxxxxxxx as c2, 
              ref_21.c1 as c3, 
              55 as c4, 
              ref_21.c0 as c5, 
              21 as c6, 
              ref_20.ttt as c7, 
              ref_20.student_id4 as c8, 
              ref_21.c1 as c9
            from 
              students3 as ref_20
                right join jennifer_1 as ref_21
                on ((1=1))
            where ref_20.ttt OR
-- 842743480
 (select student_id4 from students3)
                ) as subq_4
        inner join jennifer_4 as ref_22
              inner join students3 as ref_23
              on (ref_22.c1 &&
-- 1136968674
 ref_23.ttt)
            right join jennifer_2 as ref_24
            on (((ref_23.ttt AND
-- 2012418362
 ref_23.ttt) 
                  or ((ref_22.c0 <=
-- 1882987503
 ref_23.xxxxxxxx) 
                    and (ref_23.xxxxxxxx /
-- 1566589325
 ref_23.student_id4))) 
                or (ref_24.c0 &
-- 1989510815
 ref_23.xxxxxxxx))
          inner join jennifer_2 as ref_25
            inner join jennifer_2 as ref_26
            on ((select student_id4 from students3)
                   LIKE
-- 1201501548
 ref_25.c0)
          on ((((1=1)) 
                or ((1<>1))) 
              or (ref_23.student_id4 >=
-- 1009415262
 ref_23.student_id4))
        on ((1=1))
      left join jennifer_6 as ref_27
        left join students3 as ref_28
          inner join jennifer_3 as ref_29
                inner join jennifer_5 as ref_30
                on ((1<>1))
              left join students as ref_31
              on (ref_30.c1 is NULL)
            inner join students3 as ref_32
              left join jennifer_0 as ref_33
              on (ref_32.xxxxxxxx = ref_33.c6 )
            on (ref_29.c0 <=
-- 70562248
 ref_29.c1)
          on (67 OR
-- 1312496221
 ref_29.c0)
        on (ref_31.student_id3 is not NULL)
      on (((37 =
-- 1839218782
 ref_28.student_id4) 
            and (ref_23.ttt !=
-- 1085280757
 ref_32.ttt)) 
          and (subq_4.c0 ^
-- 1130977433
 ref_29.c1))
  where (ref_28.xxxxxxxx is not NULL) 
    or (ref_27.c0 /
-- 1566589325
 VALUES
-- 1595859505
(
        subq_4.c8))
